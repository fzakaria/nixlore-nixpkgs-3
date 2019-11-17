From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: add support for xdp sockets and ebpf jit
Date: Sun, 17 Nov 2019 14:52:51 +0000
Message-ID: <73328.rc347140827@nixpkgs.nixlore.dev>
In-Reply-To: <73328.rc347137075@nixpkgs.nixlore.dev>
References: <73328@nixpkgs.nixlore.dev> <73328.rc347137075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73328#discussion_r347140827
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -107,6 +107,11 @@ let
>        CLS_U32_PERF       = yes;
>        CLS_U32_MARK       = yes;
>        BPF_JIT            = mkIf (stdenv.hostPlatform.system == "x86_64-linux") yes;
> +      BPF_JIT_ALWAYS_ON  = mkIf (stdenv.hostPlatform.system == "x86_64-linux") yes;

I'd use `stdenv.hostPlatform.isAarch64` and `stdenv.hostPlatform.isAarch32`, if I get correctly what you mean.
