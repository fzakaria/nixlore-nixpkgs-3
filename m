From: "alorans" <alorans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: 2.1.14 -> 2.1.16
Date: Fri, 25 Dec 2026 02:22:09 +0000
Message-ID: <592171.rc5051871360@nixpkgs.nixlore.dev>
In-Reply-To: <592171.patch.6991c101db4f@nixpkgs.nixlore.dev>
References: <592171@nixpkgs.nixlore.dev> <592171.patch.6991c101db4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592171#discussion_r5051871360
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225022209.5SQRwYbQqMLaCBYQdyePHM2VirKiZwRRyCCTUon6-CM@z>

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -9,24 +9,28 @@
> [...]
> +  libz,
>  }:
>  
>  let
> -  version = "2.1.14";
> +  version = "2.1.16";
>  
>    jdk = zulu25.override { enableJavaFX = true; };

```suggestion
  jdk = zulu25;
```

The version with enableJavaFX is still vulnerable to java4shell at version 25.0.3. Without enableJavaFX it is version 25.0.5.1 and is safe.
