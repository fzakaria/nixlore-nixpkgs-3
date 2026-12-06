From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Sun, 06 Dec 2026 05:35:11 +0000
Message-ID: <595660.rc4815326692@nixpkgs.nixlore.dev>
In-Reply-To: <595660.rc4788568410@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.rc4788568410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4815326692
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206053511.mEFifAPFml2Kt7sNwPPvq35K1QDVu5yUmtttz_Jzc0g@z>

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

Ahhh, you're right. I had thought this was for `postCheckout`.
