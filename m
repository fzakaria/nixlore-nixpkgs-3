From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 16:01:09 +0000
Message-ID: <18380.rc85959390@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85959390
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -17,10 +17,43 @@ rec {
> [...]
> +            && (f.payload == null && f'.payload == null)
> +       then f.type
> +    # composed types
> +    else if (f.wrapped != null && f'.wrapped != null) && (wrapped != null)
> +       then f.type wrapped
> +    # value types
> +    else if (f.payload != null && f'.payload != null) && (payload != null)
> +       then f.type payload

note: This assumes that `null` is not a valid payload, but I am fine with this restriction.
