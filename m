From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buildkite-agents: support multiple buildkite agents
Date: Fri, 24 Jan 2020 13:40:36 +0000
Message-ID: <78373.rc370637856@nixpkgs.nixlore.dev>
In-Reply-To: <78373.patch.f003810989c5@nixpkgs.nixlore.dev>
References: <78373@nixpkgs.nixlore.dev> <78373.patch.f003810989c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78373#discussion_r370637856
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildkite-agents.nix b/nixos/tests/buildkite-agents.nix
> @@ -28,9 +23,9 @@ import ./make-test-python.nix ({ pkgs, ... }:
>      # we can't wait on the unit to start up, as we obviously can't connect to buildkite,
>      # but we can look whether files are set up correctly
>  
> -    node1.wait_for_file("/var/lib/buildkite-agent/buildkite-agent.cfg")
> -    node1.wait_for_file("/var/lib/buildkite-agent/.ssh/id_rsa")
> +    node1.wait_for_file("/var/lib/buildkite-agent-one/buildkite-agent.cfg")

… and `machine` here as well
