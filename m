From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix tunnel forwarding broken in 7.7p1
Date: Mon, 08 Oct 2018 16:40:49 +0000
Message-ID: <48031.rc223429110@nixpkgs.nixlore.dev>
In-Reply-To: <48031.patch.adf440c84bd8@nixpkgs.nixlore.dev>
References: <48031@nixpkgs.nixlore.dev> <48031.patch.adf440c84bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48031#discussion_r223429110
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
>  
>    patches =
>      [
> +      ./fix-tunnel-forwarding-broken-in-7.7p1.patch

I assume using `fetchpatch` was not possible for this package because it is in stdenv?
