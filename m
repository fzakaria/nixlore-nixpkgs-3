From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: 1.2 -> 1.3
Date: Mon, 20 Mar 2017 19:52:08 +0000
Message-ID: <24105.rc106999494@nixpkgs.nixlore.dev>
In-Reply-To: <24105.patch.65db7d1cd704@nixpkgs.nixlore.dev>
References: <24105@nixpkgs.nixlore.dev> <24105.patch.65db7d1cd704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24105#discussion_r106999494
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/direwolf/default.nix b/pkgs/applications/misc/direwolf/default.nix
> @@ -1,38 +1,41 @@
> [...]
> -    sha256 = "0r4fgdxghh292bzhqshr7zl5cg2lfsvlgmy4d5vqcli7x6qa1gcs";
> +    rev = version;
> +    sha256 = "1x6vvl3fy70ic5pqvqsyr0bkqwim8m9jaqnm5ls8z8i66rwq23fg";
>    };
>  
>    buildInputs = [
> -    unzip alsaLib
> +    alsaLib espeak perl python

`alsaLib` is a linux only dependency. But it should work fine on other platforms without it, using something like this:

```
] ++ stdenv.lib.optional stdenv.isLinux alsaLib;
```
