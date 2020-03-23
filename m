From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: init at 0.97-0 [20.03 backport]
Date: Mon, 23 Mar 2020 01:52:25 +0000
Message-ID: <82827.rc396179827@nixpkgs.nixlore.dev>
In-Reply-To: <82827.rc396158563@nixpkgs.nixlore.dev>
References: <82827@nixpkgs.nixlore.dev> <82827.rc396158563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82827#discussion_r396179827
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute }:
> +
> +buildGoModule rec {
> +  pname = "tailscale";
> +  version = "0.97-0";

(as I tried to explain on IRC, the versioning logic of the tailscale repo is currently a bit broken, and the version names are based on the state of the non-OSS repo. So even though the code itself is all open, the releases end up pointing to an opaque commit hash right now.

I'm working on fixing that so that OSS build versions are entirely based on the OSS tree, but it's not done yet. So, just a heads up that the versioning for this package will change in the future, once all this is fixed upstream)
