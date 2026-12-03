From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: miscellaneous tidying
Date: Thu, 03 Dec 2026 17:20:10 +0000
Message-ID: <595660.rc4788568410@nixpkgs.nixlore.dev>
In-Reply-To: <595660.patch.7f9f83cb932e@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.patch.7f9f83cb932e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4788568410
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203172010.v-xwX_w0e1CI8AtUC7jIUkmReYBVeqno3onIZDs5myc@z>

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -788,9 +788,29 @@ Additionally, the following optional arguments can be given:
> [...]
> +  }
> +  ```
> +  :::
> +
>  *`postFetch`* (String)
>  
> -: Shell code executed after the repository has been fetched successfully.
> +: Shell code executed after the repository has been fetched successfully and immediately before the output hash is calculated.

```suggestion
: Shell code executed after the repository has been fetched successfully and immediately before the `.git` directory gets trimmed or deleted.
```
