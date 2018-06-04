From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Support keyfile offsets
Date: Mon, 04 Jun 2018 04:10:41 +0000
Message-ID: <41425.rc192623731@nixpkgs.nixlore.dev>
In-Reply-To: <41425.patch.690dac11f3a3@nixpkgs.nixlore.dev>
References: <41425@nixpkgs.nixlore.dev> <41425.patch.690dac11f3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41425#discussion_r192623731
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -316,6 +317,19 @@ in
> [...]
>            };
>  
> +          keyFileOffset = mkOption {
> +            default = null;
> +            example = 4096;
> +            type = types.nullOr types.int;
> +            description = ''
> +              The offset of the key file. Use this  in combination with

Minor nitpicks, but:
- You've got an extra space after "Use this"
- "use part of a file as key" - do you mean "as the key"?
- "is used as key file" - you may mean "used as a key file"?
