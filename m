From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Mon, 02 Jan 2017 10:46:34 +0000
Message-ID: <21416.rc94307925@nixpkgs.nixlore.dev>
In-Reply-To: <21416.patch.7ebcada02028@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev> <21416.patch.7ebcada02028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#discussion_r94307925
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mesos.nix b/nixos/tests/mesos.nix
> @@ -1,32 +1,91 @@
> [...]
> +      virtualisation.docker.enable = true;
> +      services.mesos = {
> +        slave = {
> +          enable = true;
> +          master = "master:5050";
> +          dockerRegistry = registry;
> +          executorEnvironmentVariables = {
> +            PATH = "/run/current-system/sw/bin";

Shouldn't it be the default to make Mesos on NixOS behaves the sames as in other distros? @philip-wernersbach
