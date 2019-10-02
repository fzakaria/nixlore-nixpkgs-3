From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpcap, tcpdump: 1.9.1 and 4.9.3 for many security fixes
Date: Wed, 02 Oct 2019 20:35:28 +0000
Message-ID: <70249.rc330758253@nixpkgs.nixlore.dev>
In-Reply-To: <70249.patch.dd42253a4066@nixpkgs.nixlore.dev>
References: <70249@nixpkgs.nixlore.dev> <70249.patch.dd42253a4066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70249#discussion_r330758253
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
> @@ -1,20 +1,14 @@
> [...]
> -  version = "4.9.2";
> +  version = "4.9.3";
>  
>    # leaked embargoed security update
>    src = fetchurl {
> -    url = "https://src.fedoraproject.org/lookaside/pkgs/tcpdump/tcpdump-4.9.2.tar.gz/sha512/e1bc19a5867d6e3628f3941bdf3ec831bf13784f1233ca1bccc46aac1702f47ee9357d7ff0ca62cddf211b3c8884488c21144cabddd92c861e32398cd8f7c44b/tcpdump-4.9.2.tar.gz";
> -    sha256 = "0ygy0layzqaj838r5xd613iraz09wlfgpyh7pc6cwclql8v3b2vr";
> +    url = "http://www.tcpdump.org/release/${pname}-${version}.tar.gz";

The comment above explained the unusual source location. It can be removed now.
