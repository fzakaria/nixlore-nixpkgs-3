From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: add support for xdp sockets and ebpf jit
Date: Sun, 17 Nov 2019 14:34:34 +0000
Message-ID: <73328.rc347139921@nixpkgs.nixlore.dev>
In-Reply-To: <73328.rc347137075@nixpkgs.nixlore.dev>
References: <73328@nixpkgs.nixlore.dev> <73328.rc347137075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73328#discussion_r347139921
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -107,6 +107,11 @@ let
>        CLS_U32_PERF       = yes;
>        CLS_U32_MARK       = yes;
>        BPF_JIT            = mkIf (stdenv.hostPlatform.system == "x86_64-linux") yes;
> +      BPF_JIT_ALWAYS_ON  = mkIf (stdenv.hostPlatform.system == "x86_64-linux") yes;

they have. is there a sane way to implement the check? ( like [ "arm", "arm64", ... ].exists platform?
