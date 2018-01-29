From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Better use the module type system in platform parsing
Date: Mon, 29 Jan 2018 23:12:08 +0000
Message-ID: <34400.rc164594749@nixpkgs.nixlore.dev>
In-Reply-To: <34400.patch.c5057847443a@nixpkgs.nixlore.dev>
References: <34400@nixpkgs.nixlore.dev> <34400.patch.c5057847443a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34400#discussion_r164594749
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -4,36 +4,69 @@
> [...]
> +    name = "significant-byte";
> +    description = "Endianness";
> +    merge = mergeOneOption;
> +  };
> +
> +  types.significantByte = enum (attrValues significantBytes);
> +
> +  significantBytes = setTypes types.openSignifiantByte {

Hmm I supposed unlike the other `{}` whitelists, I'll *never* add a third endianness, so this can just be a `[ "bigEndian" "littleEndian" ]` enum?
