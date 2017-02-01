From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.14.0 -> 0.18.0
Date: Wed, 01 Feb 2017 20:56:48 +0000
Message-ID: <22332.rc98992771@nixpkgs.nixlore.dev>
In-Reply-To: <22332.patch.4d5c39611c57@nixpkgs.nixlore.dev>
References: <22332@nixpkgs.nixlore.dev> <22332.patch.4d5c39611c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22332#discussion_r98992771
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/consul-template/default.nix b/pkgs/tools/system/consul-template/default.nix
> @@ -11,6 +11,14 @@ buildGoPackage rec {
> [...]
> -    sha256 = "15zsax44g3dwjmmm4fpb54mvsjvjf3b6g3ijskgipvhcy0d3j938";
> +    sha256 = "1a1r7jwv0d4l8bcjal9chvr871hmw0ljbihgjqasp6gvjg0hfbx6";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/hashicorp/consul-template/;
> +    description = "Generic template rendering and notifications with Consul";
> +    platforms = platforms.linux;

Why is this linux only? It looks like it would work fine on other platforms to me.
