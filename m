From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 13:28:07 +0000
Message-ID: <75054.rc357644014@nixpkgs.nixlore.dev>
In-Reply-To: <75054.rc357636174@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.rc357636174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357644014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  #postFixup = ''
> +  #  wrapQtApp $out/bin/dupeguru
> +  #'';
> +
> +  #dontWrapQtApps = true;
> +
> +  #preFixup = ''
> +  #  makeWrapperArgs+=("''${gappsWrapperArgs[@]}")

Okay, the issue is that the GUI executable is in in `share`, the thing in `bin` is just a symlink. And Python infrastructure only sets up things in `bin`:

https://github.com/NixOS/nixpkgs/blob/8d5e90bdb32c7f8708a5b75eaaca00551e2f1d6b/pkgs/development/interpreters/python/mk-python-derivation.nix#L149
https://github.com/NixOS/nixpkgs/blob/8d5e90bdb32c7f8708a5b75eaaca00551e2f1d6b/pkgs/development/interpreters/python/wrap.sh#L4

Adding

```
postFixup = ''
  wrapPythonProgramsIn "$out/share/dupeguru/run.py" "$out $pythonPath"
'';

should fix that.
