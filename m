From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Wed, 01 Jul 2020 01:55:40 +0000
Message-ID: <86169.rc448072817@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r448072817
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

Mmh that's odd. Both 1 and 2 work fine on linux.

> And I wonder why gopass-ui so slow.

On linux, I noticed no slowness outside that this is an electron app.
It might be because the files are not bundled as an asar.

I did took some time to make the above discussed `electron-builder` pass for linux, and I think it was a success.
It effectively create the asar bundle and copies the (already patched) electron files from the nixpkgs electron 
derivation to the output. 
I was successful in optimizing the output size by feeding it some tree of symlinks. 

If you want to take a look:  [`default.nix::mk_electron_bundle_linux`](https://github.com/NixOS/nixpkgs/pull/86169/files#diff-3a2de39ae2114b610155ba696efb9dcaR128).

Now we might attempt to create a `mk_electron_bundle_darwin` in the same fashion.
