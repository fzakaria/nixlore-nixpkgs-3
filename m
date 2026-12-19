From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reader: fix license
Date: Sat, 19 Dec 2026 01:26:12 +0000
Message-ID: <603245.rc4985426775@nixpkgs.nixlore.dev>
In-Reply-To: <603245.patch.6b7683b5999e@nixpkgs.nixlore.dev>
References: <603245@nixpkgs.nixlore.dev> <603245.patch.6b7683b5999e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603245#discussion_r4985426775
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -1471,6 +1471,12 @@ lib.mapAttrs mkLicense (
>        fullName = "Ruby License";
>      };
>  
> +    segv = {
> +      fullName = "SEGV License";
> +      free = false;
> +      url = "https://xn--gckvb8fzb.com/segv/";
> +    };

I wonder if this could or should be marked as redistributable?

It's unclear to me whether the license considers redistribution to non-eligible actors a breach of terms, or whether that responsibility lays solely with the end user (it doesn't seem to address it, but maybe I'm overlooking something).

On the other hand, we have marked [hl3](https://firstdonoharm.dev/version/3/0/full.html) as redistributable, which this license is based on. There doesn't seem to be any relevant discussion about it though: #242035
