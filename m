From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdns-cli: init at 0.0.5
Date: Wed, 13 Nov 2019 16:35:22 +0000
Message-ID: <73313.rc345867048@nixpkgs.nixlore.dev>
In-Reply-To: <73313.patch.65a9f34ea46d@nixpkgs.nixlore.dev>
References: <73313@nixpkgs.nixlore.dev> <73313.patch.65a9f34ea46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73313#discussion_r345867048
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tdns-cli/default.nix b/pkgs/tools/networking/tdns-cli/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0nn036in5j1h0vxkwif0lf7fn900zy4f4kxlzy6qdx3jakgmxvwh";
> +  };
> +
> +  cargoSha256 = "0h41ws3jcxb90mhnznckfkfv0mpx6ykga7087bipbaw2fqhr7izd";
> +
> +  meta = with stdenv.lib; {
> +    description = "DNS tool that aims to replace dig and nsupdate";
> +    homepage = https://github.com/rotty/tdns-cli;

We're discouraging and trying to eventually deprecate the URL syntax. See here for more details: NixOS/rfcs#45

```suggestion
    homepage = "https://github.com/rotty/tdns-cli";
```
