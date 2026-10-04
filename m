From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc.libbpf-tools: init at 0.37.0
Date: Sun, 04 Oct 2026 10:27:25 +0000
Message-ID: <488231.rc4177112340@nixpkgs.nixlore.dev>
In-Reply-To: <488231.patch.ffe5946480e6@nixpkgs.nixlore.dev>
References: <488231@nixpkgs.nixlore.dev> <488231.patch.ffe5946480e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488231#discussion_r4177112340
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004102725.KtaSjZxAdL0ICiiKNIZV-r9xbRNTInQX4a7_v_yJQ5M@z>

> diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
> @@ -32,6 +38,53 @@ python3Packages.buildPythonApplication rec {
> [...]
> +
> +    hardeningDisable = [ "all" ];
> +
> +    makeFlags = [
> +      "prefix=${placeholder "out"}"
> +      "USE_BLAZESYM=1"
> +      "BPFTOOL=${lib.getExe' bpftools "bpftool"}"
> +      "INCLUDES=-I$(OUTPUT) -I${libbpf}/include/uapi -I${libbpf}/include"

I'm curious why you needed this, I could build without overriding `INCLUDES`
