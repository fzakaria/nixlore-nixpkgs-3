From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Wed, 20 Nov 2019 21:39:35 +0000
Message-ID: <73254.c556432991@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-556432991
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as before, doing the same, but taking the last commit on `master`, works fine:

```diff
-     url = https://github.com/nixos/nixpkgs/archive/08e503bac6decf9a3e01b79ab1f9788bf76380b1.tar.gz;
-     sha256 = "1xf26fd1ahmz1m3si431xx8q8fs4xkbs6h4cznndgrr3hlafdgvg";
+     url = https://github.com/nixos/nixpkgs/archive/0af613569c9056b2fa1c95b4a99dcb41219bb6dd.tar.gz;
+     sha256 = "07g3mlh0vfbz24v1dqwa0b72wkqky5zjp5yvbmy5cflirz12izzs";
```

```
$ cd /tmp && mkdir test && cd test
$ cat shell.nix
{ pkgs ? import (builtins.fetchTarball {
    url = https://github.com/nixos/nixpkgs/archive/0af613569c9056b2fa1c95b4a99dcb41219bb6dd.tar.gz;
    sha256 = "07g3mlh0vfbz24v1dqwa0b72wkqky5zjp5yvbmy5cflirz12izzs";
  }) {}
}:
pkgs.mkShell {
  name = "dev-shell";
  buildInputs = [ pkgs.python37Full pkgs.pipenv];
}
$ nix-shell --pure
[nix-shell:/private/tmp/test]$ pipenv install wheel
Creating a Pipfile for this project…
Installing wheel…
Adding wheel to Pipfile's [packages]…
✔ Installation Succeeded 
Pipfile.lock not found, creating…
Locking [dev-packages] dependencies…
Locking [packages] dependencies…
✔ Success! 
Updated Pipfile.lock (fcf4b1)!
Installing dependencies from Pipfile.lock (fcf4b1)…
  🐍   ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 1/1 — 00:00:00
To activate this project's virtualenv, run pipenv shell.
Alternatively, run a command inside the virtualenv with pipenv run.

[nix-shell:/private/tmp/test]$ 
```
