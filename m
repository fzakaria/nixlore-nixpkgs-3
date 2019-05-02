From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Thu, 02 May 2019 04:41:57 +0000
Message-ID: <60664.rc280287731@nixpkgs.nixlore.dev>
In-Reply-To: <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r280287731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/layers/1_util.nix b/pkgs/tools/security/ghidra/layers/1_util.nix
> @@ -0,0 +1,63 @@
> [...]
> +      mkRunline = self.callPackage ((import ../lib/mkRunline.nix) self.config.defaultOpts) {};
> +
> +      poorMkGradle = self.callPackage ../lib/poorMkGradle.nix {};
> +
> +      jdkWrapper = src: dst: ''
> +        makeWrapper "$out/${src}" "$out/${dst}" \
> +          --prefix PATH : '${self.pkgs.lib.makeBinPath [ self.jdk ]}' \
> +          --run '. ${self.jdk}/nix-support/setup-hook' #set JAVA_HOME

We not setting JAVA_HOME directly?
