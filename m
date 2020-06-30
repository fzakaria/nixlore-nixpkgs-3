From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Tue, 30 Jun 2020 00:33:02 +0000
Message-ID: <86169.rc447337578@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r447337578
X-GitHub-Login: jraygauthier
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

Indeed quite tough to get right, I have been working on this many hours, and still note quite there. I thing we might be able to do something with this `electron-builder` with some careful hacks. It might be some efforts though.

Would the current state of thing be sufficient for a initial iteration (this PR)? I think we can put the extra effort to get it perfectly right in subsequent iterations.

By curiosity, did you notice what kind of things were missing using the current exe under bin as opposed to the full dmg release? I would assume some icon things a bit like the free desktop spec?

I shall be looking at what can be done with the `electron-builder` linux output. I think the same kind of principles should be applicable to its darwin out.
