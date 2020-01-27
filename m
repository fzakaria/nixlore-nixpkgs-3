From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Mon, 27 Jan 2020 16:11:11 +0000
Message-ID: <71529.rc371333814@nixpkgs.nixlore.dev>
In-Reply-To: <71529.patch.75f0dea12e90@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.patch.75f0dea12e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r371333814
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel.nix b/nixos/modules/hardware/cpu/intel.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  config = mkMerge [
> +    (mkIf intel.updateMicrocode {
> +      # Microcode updates must be the first item prepended in the initrd
> +      boot.initrd.prepend = mkOrder 1 [ "${pkgs.microcodeIntel}/intel-ucode.img" ];
> +    })
> +
> +    (mkIf (intel.sgx.enable || intel.aesmd.enable) {

Can `aesmd` be used without `sgx`? If not, then you should add an assertion like `aesmd.enable -> sgx.enable` and change this here to `mkIf sgx.enable`
