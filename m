From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 13:40:23 +0000
Message-ID: <78373.rc370637775@nixpkgs.nixlore.dev>
In-Reply-To: <78373.patch.f003810989c5@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.patch.f003810989c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370637775
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildkite-agents.nix b/nixos/tests/buildkite-agents.nix
> @@ -6,18 +6,13 @@ import ./make-test-python.nix ({ pkgs, ... }:
>      maintainers = [ flokli ];
>    };
>  
> -  nodes = {
> -    node1 = { pkgs, ... }: {
> -      services.buildkite-agent = {
> -        enable = true;
> +  nodes.node1 = { pkgs, ... }: {

If we're back to one vm, this can be just `machine = { pkgs, ...}: {`…
