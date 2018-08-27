From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 09:00:46 +0000
Message-ID: <45637.rc212910510@nixpkgs.nixlore.dev>
In-Reply-To: <45637.r149633150@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev> <45637.r149633150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212910510
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -171,7 +171,7 @@ rec {
>                         fna);
>        in if fna == {}    then "<λ>"
>                           else "<λ:{${showFnas}}>"
> -    else abort "generators.toPretty: should never happen (v = ${v})";
> +    else throw "generators.toPretty: should never happen (v = ${v})";

`abort`, is a failed pattern match and thus a programmer error.
