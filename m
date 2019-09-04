From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Wed, 04 Sep 2019 23:40:11 +0000
Message-ID: <68035.c528133379@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-528133379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GLib has a [keyfile parser](https://lazka.github.io/pgi-docs/#GLib-2.0/classes/KeyFile.html#GLib.KeyFile.load_from_file) but it is not very Pythonic:

```python
#!/usr/bin/env nix-shell
#!nix-shell -p python3.pkgs.pygobject3 -p glib -i python3
import gi
gi.require_version('GLib', '2.0')

import argparse
import sys

from gi.repository import GLib
from pathlib import Path

PATH_KEYS = [
GLib.KEY_FILE_DESKTOP_KEY_EXEC,
GLib.KEY_FILE_DESKTOP_KEY_TRY_EXEC,
]

def absolutize(value, bindir):
	executable = bindir / Path(value).name
	if executable.is_file():
		return executable
	else:
		raise FileNotFoundError(f'{executable} does not exist')


if __name__ == '__main__':
	parser = argparse.ArgumentParser(description='Absolutize desktop files')
	parser.add_argument('prefix', help='Path where to base applicationsdir and bindir on')
	args = parser.parse_args()

	applicationsdir = Path(args.prefix, 'share', 'applications')
	bindir = Path(args.prefix, 'bin')
	for desktop_path in applicationsdir.iterdir():
		print(f'Patching {desktop_path}', file=sys.stderr)
		if desktop_path.suffix == '.desktop':
			desktop = GLib.KeyFile()
			desktop.load_from_file(desktop_path.as_posix(), GLib.KeyFileFlags.KEEP_TRANSLATIONS | GLib.KeyFileFlags.KEEP_COMMENTS)
			groups, _len = desktop.get_groups()
			for group in groups:
				for key in PATH_KEYS:
					try:
						value = desktop.get_string(group, key)
						if value:
							# TODO: parse the Exec lines according to https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s07.html
							print(f'\tReplacing [{group}]{key}={value}', file=sys.stderr)
							executable, rest = value.split(' ', 1)
							if '"' in executable:
								print(f'\t\tSkipping executable containing quotes', file=sys.stderr)
							else:
								new_value = f'{absolutize(executable, bindir)} {rest}'
								desktop.set_string(group, key, new_value)
					except GLib.Error as e:
						if not e.code == GLib.KeyFileError.KEY_NOT_FOUND:
							raise e
			desktop.save_to_file(desktop_path.as_posix())
```
