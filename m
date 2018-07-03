From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscircle: init at v1.0.0
Date: Tue, 03 Jul 2018 05:12:14 +0000
Message-ID: <42870.c402015098@nixpkgs.nixlore.dev>
In-Reply-To: <42870@nixpkgs.nixlore.dev>
References: <42870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42870#issuecomment-402015098
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cheers, will fix ASAP

On Tue, Jul 3, 2018, 04:26 Ryan Mulligan <notifications@github.com> wrote:

> *@ryantm* requested changes on this pull request.
> ------------------------------
>
> In pkgs/os-specific/linux/pscircle/default.nix
> <https://github.com/NixOS/nixpkgs/pull/42870#discussion_r199668087>:
>
> > @@ -0,0 +1,27 @@
> +{ stdenv, meson, pkgconfig, ninja, cairo
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "pscircle-${version}";
> +  version = "1.0.0";
> +
> +  src = fetchGit {
> +    url = "https://gitlab.com/mildlyparallel/pscircle.git";
> +    rev = "3ddc37dd859472a28e2d12b518201db7793f004a";
> +  };
>
> This is failing to evaluate because you are missing the sha256 attribute
> that would make this a fixed-output derivation. Here is an example:
> https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/misc/gnuk/default.nix
>
> You can get the correct sha256 attribute by running nix-prefetch-url -A
> pscircle.src.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/42870#pullrequestreview-133831088>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACW65jlAlVKMBHR2Lb3bUYSzShpNIRWBks5uCtZkgaJpZM4U_OGE>
> .
>
