From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: fix linux-4.8 patch sha
Date: Mon, 17 Apr 2017 15:00:58 +0000
Message-ID: <24969.rc111754311@nixpkgs.nixlore.dev>
In-Reply-To: <24969.patch.d857b2d2fa2f@nixpkgs.nixlore.dev>
References: <24969@nixpkgs.nixlore.dev> <24969.patch.d857b2d2fa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24969#discussion_r111754311
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation {
>      (fetchpatch {
>        name = "linux-4.8.patch";
>        url = "https://aur.archlinux.org/cgit/aur.git/plain/004-linux48.patch?h=broadcom-wl-dkms";

I would suggest to choose a stable url like: https://git.archlinux.org/svntogit/community.git/plain/trunk/004-linux48.patch?h=packages/broadcom-wl-dkms&id=8c6d80fc77eb20cbb4fd0eca71fa8a03b9447c3f (points to a commit rather then a branch).
