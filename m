From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shrink GCE bootstrap image to minimum size, and auto-expand it to actual size on first boot.
Date: Sun, 26 Mar 2017 19:10:27 +0000
Message-ID: <24360.rc108068328@nixpkgs.nixlore.dev>
In-Reply-To: <24360.patch.72ec884cc65c@nixpkgs.nixlore.dev>
References: <24360@nixpkgs.nixlore.dev> <24360.patch.72ec884cc65c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24360#discussion_r108068328
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -261,7 +262,7 @@ in
>      "kernel.kptr_restrict" = mkDefault "1";
>  
>      # set ptrace protections
> -    "kernel.yama.ptrace_scope" = mkDefault "1";
> +    "kernel.yama.ptrace_scope" = mkOverride 999 "1";

Using 500 like in #24267 makes more sense IMHO.
