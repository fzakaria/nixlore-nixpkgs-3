From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Sun, 05 Jan 2020 22:44:12 +0000
Message-ID: <75539.rc363122457@nixpkgs.nixlore.dev>
In-Reply-To: <75539.patch.a46679facd38@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev> <75539.patch.a46679facd38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#discussion_r363122457
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -120,6 +121,7 @@ let
>        isOptionType mkOptionType;
>      inherit (asserts)
>        assertMsg assertOneOf;
> +    inherit (cli) encodeGNUCommandLine;

```suggestion
    inherit (cli) encodeGNUCommandLine toGNUCommandLine;
```
