From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Sat, 26 Oct 2019 21:40:49 +0000
Message-ID: <71529.rc339316912@nixpkgs.nixlore.dev>
In-Reply-To: <71529.patch.75f0dea12e90@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.patch.75f0dea12e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r339316912
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/intel-sgx.nix b/nixos/modules/hardware/intel-sgx.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +with lib;
> +let
> +  cfg = config.hardware.cpu.intel.sgx;
> +in
> +{
> +  options = {
> +    hardware.cpu.intel.sgx = {

I think it would make sense to move this option to the `intel-microcode.nix` module and rename it to `intel.nix`.
