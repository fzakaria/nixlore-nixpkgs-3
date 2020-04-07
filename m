From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acpi-call: switch to nix-community fork
Date: Tue, 07 Apr 2020 20:33:15 +0000
Message-ID: <84597.rc405094440@nixpkgs.nixlore.dev>
In-Reply-To: <84597.patch.1ae03c9db120@nixpkgs.nixlore.dev>
References: <84597@nixpkgs.nixlore.dev> <84597.patch.1ae03c9db120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84597#discussion_r405094440
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/acpi-call/default.nix b/pkgs/os-specific/linux/acpi-call/default.nix
> @@ -1,43 +1,31 @@
> [...]
> +  name = "acpi-call-2020-04-07-${kernel.version}";
>  
> -  src = fetchgit {
> -    url = "git://github.com/mkottman/acpi_call.git";
> -    rev = "ac67445bc75ec4fcf46ceb195fb84d74ad350d51";
> -    sha256 = "0jl19irz9x9pxab2qp4z8c3jijv2m30zhmnzi6ygbrisqqlg4c75";
> +  src = fetchFromGitHub {
> +    owner = "Mic92";

PR description says «nix-community», is this a before-transfer version?
