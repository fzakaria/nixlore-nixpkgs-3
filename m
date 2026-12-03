From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Thu, 03 Dec 2026 17:20:10 +0000
Message-ID: <595660.rc4788568410@nixpkgs.nixlore.dev>
In-Reply-To: <595660.patch.460abe522f25@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.patch.460abe522f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4788568410
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203172010.ZnNzmG54_w2Yvj4reQcvTbnyPx9QjLh59HsB4awabo8@z>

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
