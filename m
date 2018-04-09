From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 12:00:54 +0000
Message-ID: <38642.c379727699@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379727699
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me. If I run nix-build -A guake after applying this patch I get the error:
```bash
Warning: Schema ?guake.hooks? has path ?/apps/guake/hooks/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
for f in $(find po -iname "*.mo"); do \
        l="${f%%.*}"; \
        lb=$(basename $l); \
        install -Dm644 "$f" "/nix/store/8j992bjl427czpx78r1x3mdjaqwgr21d-guake-3.0.5/share/locale/$lb/LC_MESSAGES/guake.mo"; \
done;
# you probably want to execute this target with sudo:
# sudo make install
Installing from on your system is not recommended.
Please prefer you application package manager (apt, yum, ...)
Exception:
Traceback (most recent call last):
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/basecommand.py", line 215, in main
    status = self.run(options, args)
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/commands/install.py", line 272, in run
    with self._build_session(options) as session:
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/basecommand.py", line 72, in _build_session
    insecure_hosts=options.trusted_hosts,
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/download.py", line 329, in __init__
    self.headers["User-Agent"] = user_agent()
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/download.py", line 93, in user_agent
    from pip._vendor import distro
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 1050, in <module>
    _distro = LinuxDistribution()
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 595, in __init__
    self._distro_release_info = self._get_distro_release_info()
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 995, in _get_distro_release_info
    distro_info = self._parse_distro_release_file(filepath)
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 1018, in _parse_distro_release_file
    return self._parse_distro_release_content(fp.readline())
  File "/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/lib/python3.6/encodings/ascii.py", line 26, in decode
    return codecs.ascii_decode(input, self.errors)[0]
UnicodeDecodeError: 'ascii' codec can't decode byte 0xe6 in position 48: ordinal not in range(128)
Traceback (most recent call last):
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/bin/.pip3-wrapped", line 12, in <module>
    sys.exit(main())
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/__init__.py", line 233, in main
    return command.main(cmd_args)
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/basecommand.py", line 251, in main
    timeout=min(5, options.timeout)) as session:
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/basecommand.py", line 72, in _build_session
    insecure_hosts=options.trusted_hosts,
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/download.py", line 329, in __init__
    self.headers["User-Agent"] = user_agent()
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/download.py", line 93, in user_agent
    from pip._vendor import distro
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 1050, in <module>
    _distro = LinuxDistribution()
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 595, in __init__
    self._distro_release_info = self._get_distro_release_info()
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 995, in _get_distro_release_info
    distro_info = self._parse_distro_release_file(filepath)
  File "/nix/store/grsdsbb6wcay289jxxmxddgp7hwsvawb-python3.6-pip-9.0.1/lib/python3.6/site-packages/pip/_vendor/distro.py", line 1018, in _parse_distro_release_file
    return self._parse_distro_release_content(fp.readline())
  File "/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/lib/python3.6/encodings/ascii.py", line 26, in decode
    return codecs.ascii_decode(input, self.errors)[0]
UnicodeDecodeError: 'ascii' codec can't decode byte 0xe6 in position 48: ordinal not in range(128)
make: *** [Makefile:41: install-system] Error 1
builder for '/nix/store/vibcrynznj540qaphd5sz7fq1gp6m1xn-guake-3.0.5.drv' failed with exit code 2
error: build of '/nix/store/vibcrynznj540qaphd5sz7fq1gp6m1xn-guake-3.0.5.drv' failed
```
Granted that's on deepin I'm going to boot NixOS and see if it happens on that.
