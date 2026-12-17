From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Thu, 17 Dec 2026 22:41:51 +0000
Message-ID: <600960.rc4970259401@nixpkgs.nixlore.dev>
In-Reply-To: <600960.patch.bf80acdde8f6@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.patch.bf80acdde8f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4970259401
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217224151.ozq7Rz3_9n-EmsX_kSV4XxOOYUwXoiRNqjmxXt1p12s@z>

> diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
> @@ -168,7 +168,23 @@ in
>            "SQLITE_DB_PATH"
>            "INTERNAL_BACKEND_URL"
>          ]
> -    );
> +      )
> +      ++ (concatMap

```suggestion
      ++ (map
```
