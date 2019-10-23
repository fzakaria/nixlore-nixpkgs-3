From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Repaired pythonModules.qscintilla-qt5
Date: Wed, 23 Oct 2019 07:27:19 +0000
Message-ID: <71641.rc337886199@nixpkgs.nixlore.dev>
In-Reply-To: <71641.patch.9209dcf0303d@nixpkgs.nixlore.dev>
References: <71641@nixpkgs.nixlore.dev> <71641.patch.9209dcf0303d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71641#discussion_r337886199
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -27,6 +27,8 @@ buildPythonPackage {
>      lndir ${pyqt5} $out
>      rm -rf "$out/nix-support"
>      cd Python
> +    sed -i configure.py \

`sed` is usually not the most future proof option, since if the upstream file changes, this will fail to apply silently.

`substituteInPlace` should be preferred for this reason (https://nixos.org/nixpkgs/manual/#fun-substituteInPlace), or a plain old patch if you prefer.
