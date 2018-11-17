From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add openconnect pa
Date: Sat, 17 Nov 2018 19:54:35 +0000
Message-ID: <50513.rc234419322@nixpkgs.nixlore.dev>
In-Reply-To: <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev> <50513.patch.88eb07017fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513#discussion_r234419322
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dlenski";
> +    repo = "openconnect";
> +    rev = "e5fe063a087385c5b157ad7a9a3fa874181f6e3b";
> +    sha256 = "0ywacqs3nncr2gpjjcz2yc9c6v4ifjssh0vb07h0qff06whqhdax"; 
> +  };
> +
> +

Looking at the other `openconnect` derivation I think it was a good idea to have

```
outputs = [ "out" "dev" ];
```

To lighten it a bit.
