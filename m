From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Mon, 06 Aug 2018 20:31:01 +0000
Message-ID: <43852.rc208019712@nixpkgs.nixlore.dev>
In-Reply-To: <43852.rc207981643@nixpkgs.nixlore.dev>
References: <43852@nixpkgs.nixlore.dev> <43852.rc207981643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852#discussion_r208019712
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/durations.nix b/lib/durations.nix
> @@ -0,0 +1,245 @@
> [...]
> +        else acc;
> +    in
> +      if str == ""
> +      then err "Cannot be empty string."
> +      else foldl' add (duration 0) lstScaled;
> +
> +  # Duration value constructor.
> +  duration = ms: {

Nice idea, fixed.
