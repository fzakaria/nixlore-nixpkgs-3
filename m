From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:45:14 +0000
Message-ID: <513841.rc3262385141@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.57a0e40ae9d1@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.57a0e40ae9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262385141
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214514.H3e7UFITmSsbzlPUM6wAffmI1XCtbwi3s4VB3CdrG30@z>

> diff --git a/pkgs/by-name/to/tokenizers-cpp/package.nix b/pkgs/by-name/to/tokenizers-cpp/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  buildInputs = [
> +    msgpack-cxx
> +    sentencepiece
> +    tokenizers-c
> +  ];
> +
> +  cmakeFlags = [
> +    "-DTOKENIZERS_RUST_LIB_PATH=${tokenizers-c}/lib/libtokenizers_c.a"

```suggestion
    (lib.cmakeFeature "TOKENIZERS_RUST_LIB_PATH" "${lib.getLib tokenizers-c}/lib/libtokenizers_c.a")
```
