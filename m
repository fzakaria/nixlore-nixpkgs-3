From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: QTEE minkipc stack
Date: Mon, 14 Dec 2026 20:54:32 +0000
Message-ID: <602453.rc4920073678@nixpkgs.nixlore.dev>
In-Reply-To: <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev> <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453#discussion_r4920073678
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214205432.0i3RVY8cXxgkueqsn-SNRfuqLd9nvtnzHwmrnF8-fsQ@z>

> diff --git a/nixos/modules/services/hardware/minkipc.nix b/nixos/modules/services/hardware/minkipc.nix
> @@ -0,0 +1,109 @@
> [...]
> +    ;
> +
> +  cfg = config.services.minkipc;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.dmfrpro ];
> +
> +  options.services.minkipc = {

I decided to maintain "qualcomm's TEE supplicant" separated from existing `services.tee-supplicant`:

1. I tried a unified tee-supplicant module and this is awful. Core problem is that OP-TEE loads plugins at runtime (thus we have pluginsDir option) while QTEE loads "plugins" at compile time

2. Theoretically several TEEs may run on the same machine (at least via Hafnium on v8.4+). Despite no vendor does this (and probably won't do in the future) separated supplicant modules may coexist (however this will require patching QTEE because it hardcodes /dev/tee0 in the code & udev rules while OP-TEE supports dynamic /dev/teeX discovery)

3. Both modules are simple, while unified tee-supplicant is kinda hard to read.

4. In the future there's a chance that other ARM vendor custom TEE services in nixpkgs will appear, each with own quirks. Stacking all this to services.tee-supplicant will produce unmaintainable mess
