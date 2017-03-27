From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shrink GCE bootstrap image to minimum size, and auto-expand it to actual size on first boot.
Date: Mon, 27 Mar 2017 14:17:13 +0000
Message-ID: <24360.rc108179874@nixpkgs.nixlore.dev>
In-Reply-To: <24360.rc108068328@nixpkgs.nixlore.dev>
References: <24360@nixpkgs.nixlore.dev> <24360.rc108068328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24360#discussion_r108179874
X-GitHub-Login: clefru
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

You are right. I dropped the commit changing this line.
