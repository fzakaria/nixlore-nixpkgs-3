From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: init at 0.97-0 [20.03 backport]
Date: Mon, 23 Mar 2020 01:46:12 +0000
Message-ID: <82827.rc396178847@nixpkgs.nixlore.dev>
In-Reply-To: <82827.rc396158563@nixpkgs.nixlore.dev>
References: <82827@nixpkgs.nixlore.dev> <82827.rc396158563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82827#discussion_r396178847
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

Done. However, just flagging that this will be a problem for future releases. Upstream, I'm about to mark 0.97-40 as stable, which will be the version number burned into the binaries. `v0.97` doesn't appear anywhere in the software itself.

Fortunately, Nix itself doesn't care about the version number, so I'm happy with whatever is acceptable to nixpkgs for now, until we get to a release that's unrepresentable.
