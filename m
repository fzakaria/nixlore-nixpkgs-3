From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 14 May 2020 17:20:52 +0000
Message-ID: <76653.rc425305536@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc425102445@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc425102445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r425305536
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,94 @@
> [...]
> +```
> +
> +or
> +
> +```
> +agda.withPackages (p: [ p.standard-library ])
> +```
> +

@alexarice 
No, it's not the same. It's meant to cover case when:
```
agda.withPackages {
  pkgs = [ agdaPackages.standard-library ];
  ghc = /* ... */;
}
```
but again, this interface should not exist in the first place IMO.
