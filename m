From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sun, 30 Oct 2016 17:55:36 +0000
Message-ID: <19973.rc85665086@nixpkgs.nixlore.dev>
In-Reply-To: <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85665086
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -1,67 +1,65 @@
> [...]
> -    maintainers = [ maintainers.goibhniu maintainers.havvy maintainers.gilligan maintainers.cko ];
> -    platforms = platforms.linux ++ platforms.darwin;
> -  };
> +    meta = {
> +      description = "Event-driven I/O framework for the V8 JavaScript engine";
> +      homepage = http://nodejs.org;
> +      license = licenses.mit;
> +      maintainers = [ maintainers.goibhniu maintainers.havvy maintainers.gilligan maintainers.cko ];

`with maintainers; [ ... ];`
