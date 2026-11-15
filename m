From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sun, 15 Nov 2026 15:28:27 +0000
Message-ID: <587965.rc4579004914@nixpkgs.nixlore.dev>
In-Reply-To: <587965.patch.835ec82aca07@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.patch.835ec82aca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4579004914
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115152827.xB-EGvTPIGNc2YXq3kE_51aU6vnuhdocNulaFx-n3sM@z>

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -227,10 +294,34 @@ in
> [...]
> +            message = "boot.binfmt.registrations.\"${name}\" cannot have fixBinary when the interpreter is invoked through a shell.";
> +          }
> +          {
> +            assertion = !isBpf -> (reg.magicOrExtension != null && reg.interpreter != null);
> +            message = "boot.binfmt.registrations.\"${name}\" needs magicOrExtension and interpreter unless recognitionType is \"bpf\".";
> +          }
> +          {
> +            assertion = isBpf -> reg.bpfHandler != null;

Same here
