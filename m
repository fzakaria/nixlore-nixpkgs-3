From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sun, 28 Jun 2020 21:16:45 +0000
Message-ID: <86169.rc446699226@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r446699226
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

We might definitely fool `electron-builder` by downloading / unpacking the things it needs (<https://github.com/electron/electron/releases/download/v7.2.3/electron-v7.2.3-darwin-x64.zip>) under `$tmpdir/.cache/electron/` and set this temps dir as `HOME`.
