From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 07 Dec 2019 12:37:25 +0000
Message-ID: <36759.c562847759@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-562847759
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 things for upstream. (That I know of so far).
* Have lockfile be written to somewhere else. (Could be /tmp, XDG_RUNTIME_DIR or XDG_HOME_CACHE)
* Have a config to disable writing to `version` file on every command. For this they could check the `--no-version-check` argument which already exists.
* Have a config to disable the self update function in the `flutter` bash script.

The last one can be easily patched out by us because it's just commenting out a function call in the bash script. The first two require patching the source code and rebuilding the flutter tool.
