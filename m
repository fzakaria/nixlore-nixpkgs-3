From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat-utils: init at 1.9
Date: Mon, 27 May 2019 09:31:09 +0000
Message-ID: <62098.rc287717538@nixpkgs.nixlore.dev>
In-Reply-To: <62098.patch.c5be0e5f050d@nixpkgs.nixlore.dev>
References: <62098@nixpkgs.nixlore.dev> <62098.patch.c5be0e5f050d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62098#discussion_r287717538
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcat-utils/default.nix b/pkgs/tools/security/hashcat-utils/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "hashcat-utils";
> +    rev = "v${version}";
> +    sha256 = "0wgc6wv7i6cs95rgzzx3zqm14xxbjyajvcqylz8w97d8kk4x4wjr";
> +  };
> +
> +  sourceRoot = "source/src";
> +
> +  installPhase = ''

Instead you can do
```nix
  installPhase = ''
    runHook preInstall
    install -Dm0555 *.bin -t $out/bin
    install -Dm0555 *.pl -t $out/bin
    runHook postInstall
  '';
```

This also install the perl script tools.
Also: do we want to keep the extension `.bin` and `.pl` for each command?
