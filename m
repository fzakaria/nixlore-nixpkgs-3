From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 01:21:08 +0000
Message-ID: <84122.rc405204633@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405204633
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -46,10 +46,12 @@
> [...]
> -      fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D";
> -    }];
> +    keys = [
> +      {
> +        longkeyid = "rsa8192/0x87027528B006D66D";
> +        fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D";
> +      }
> +    ];

Shouldn't be expanded because the `{[` is inline in the first place.

All result in this file is about this issue.
