From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Thu, 09 Jul 2020 00:43:54 +0000
Message-ID: <86169.rc451900915@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r451900915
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

> I wonder however, will the program be available to be launched from a shell/terminal if not under bin?

No, it will not be available from a shell, but from Launchpad. I see no reason to launch such GUI app from a shell, there is `gopass` for that.
