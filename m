From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Tue, 30 Jun 2020 08:17:59 +0000
Message-ID: <86169.rc447498917@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r447498917
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/default.nix b/pkgs/applications/misc/gopass-ui/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    tslint '{src,test,mocks}/**/*.{ts,tsx,js,jsx}' --project ./tsconfig.json
> +    jest --testRegex '\.test\.tsx?$'
> +
> +    # npm run test:integration
> +    # jest --testRegex '\.itest\.ts$'
> +  '';
> +
> +  installPhase = ''

> Would the current state of thing be sufficient for a initial iteration (this PR)?

Sure.

> By curiosity, did you notice what kind of things were missing using the current exe under bin as opposed to the full dmg release?

I noticed 2 issues now:
1. "Copy to clipboard" doesn't work (error message: "Oops, something went wrong. Please try again."), but it doesn't work with .dmg as well.
2. "Search..." form doesn't work (just can't type in), but it works with .dmg.

And I wonder why gopass-ui so slow.
