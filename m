From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:44:20 +0000
Message-ID: <82932.rc394935414@nixpkgs.nixlore.dev>
In-Reply-To: <82932.rc394923408@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev> <82932.rc394923408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r394935414
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -22,12 +20,14 @@ rec {
> [...]
> -      if attrPath == [] then e
> -      else if e ? ${attr}
> -      then attrByPath (tail attrPath) default e.${attr}
> -      else default;
> +      if attrPath == [ ] then e
> +      else
> +        if e ? ${attr}
> +        then attrByPath (tail attrPath) default e.${attr}

I agree this case would be better with `else if` but not worth it. I have commented on a larger example.
