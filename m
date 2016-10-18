From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added package for dehydrated.
Date: Tue, 18 Oct 2016 18:08:18 +0000
Message-ID: <19651.rc83915641@nixpkgs.nixlore.dev>
In-Reply-To: <19651.rc83900556@nixpkgs.nixlore.dev>
References: <19651@nixpkgs.nixlore.dev> <19651.rc83900556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19651#discussion_r83915641
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/dehydrated/default.nix b/pkgs/tools/admin/dehydrated/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lukas2511";
> +    repo = "dehydrated";
> +    rev = "ec49a4433b48a7bc8f178d06dad3f55cff24bdf3";
> +    sha256 = "0prg940ykbsfb4w48bc03j5abycg8v7f9rg9x3kcva37y8ml0jsp";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

I get a 

```
/nix/store/wls1rsq5hp6hd3qpgdlxifj21synm7v6-stdenv/setup: line 884: wrapProgram: command not found
```

when I don't include this line, so it isn't (?)
