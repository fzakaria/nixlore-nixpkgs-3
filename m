From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkvm: init from https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
Date: Tue, 23 Jun 2020 20:38:10 +0000
Message-ID: <72699.rc444492356@nixpkgs.nixlore.dev>
In-Reply-To: <72699.rc430741506@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev> <72699.rc430741506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699#discussion_r444492356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkvm/default.nix b/pkgs/os-specific/linux/lkvm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "b4fc4f605fc66a0942e88f37b3a4b18671e32b0c";
> +    sha256 = "0kyb3rm98wzwgjs06crcgb39547rr4px4vap8ivm7yqnwbphr67f";
> +  };
> +
> +  buildInputs = [ libbfd zlib libaio glibc glibc.static];
> +
> +  buildPhase = ''
> +    make all

This does not seem to be resolved. What happens when you remove the `buildPhase` and leave it to the default value?
