From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftool: init at 5.1.1
Date: Mon, 13 May 2019 00:39:47 +0000
Message-ID: <61108.rc283163435@nixpkgs.nixlore.dev>
In-Reply-To: <61108.patch.46b7153d577d@nixpkgs.nixlore.dev>
References: <61108@nixpkgs.nixlore.dev> <61108.patch.46b7153d577d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61108#discussion_r283163435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftool/default.nix b/pkgs/os-specific/linux/bpftool/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    substituteInPlace ./Makefile \
> +      --replace '/usr/local' "$out" \
> +      --replace '/usr'       "$out" \
> +      --replace '/sbin'      '/bin'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Debugging/program analysis tool for the eBPF subsystem";

I believe adding a dot at the end is recommended.
