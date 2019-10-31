From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Thu, 31 Oct 2019 15:49:22 +0000
Message-ID: <71529.rc341218328@nixpkgs.nixlore.dev>
In-Reply-To: <71529.rc339317023@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.rc339317023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r341218328
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-aesmd.nix b/nixos/modules/services/hardware/intel-aesmd.nix
> @@ -0,0 +1,43 @@
> [...]
> +let
> +
> +  cfg = config.services.intel-aesmd;
> +
> +in {
> +
> +  options.services.intel-aesmd = {
> +    enable = mkOption {

I moved all the options to hardware.cpu.intel and renamed `intel-microcode.nix` to `intel.nix`
