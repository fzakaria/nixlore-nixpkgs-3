From: "craigem" <craigem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.1.0
Date: Fri, 20 Sep 2019 00:32:10 +0000
Message-ID: <69074.rc326433356@nixpkgs.nixlore.dev>
In-Reply-To: <69074.rc326038944@nixpkgs.nixlore.dev>
References: <69074@nixpkgs.nixlore.dev> <69074.rc326038944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69074#discussion_r326433356
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix b/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, go, buildGoPackage, fetchFromGitHub }:
> +
> +let
> +  goPackagePath = "github.com/buildkite/buildkite-agent-metrics";

Great point @alexarice - I was just rather blindly following the convention of related Go packages, such as Prometheus. I've corrected this in the most recent commit.
