From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Mon, 26 Aug 2019 13:56:46 +0000
Message-ID: <67392.rc317615350@nixpkgs.nixlore.dev>
In-Reply-To: <67392.rc317606576@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev> <67392.rc317606576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#discussion_r317615350
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -63,6 +63,9 @@ rec {
>          # Pointless to do this on a remote machine.
>          preferLocalBuild = true;
>          allowSubstitutes = false;
> +        meta = {
> +          binPath = destination;

While working on this PR I discovered that there is already an `executables` (plural) attribute. I have no idea what it's for.
```
$ rg "executables = \["
pkgs/os-specific/linux/autofs/default.nix
45:    executables = [ "automount" ];

pkgs/tools/text/patchutils/generic.nix
23:    executables = [ "combinediff" "dehtmldiff" "editdiff" "espdiff"

pkgs/tools/backup/dirvish/default.nix
13:  executables = [ "dirvish" "dirvish-runall" "dirvish-expire" "dirvish-locate" ];
```
