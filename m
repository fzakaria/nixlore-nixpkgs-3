From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stuck trying to add a binary cache
Date: Sat, 06 Jul 2019 06:27:20 +0000
Message-ID: <64359.c508901369@nixpkgs.nixlore.dev>
In-Reply-To: <64359@nixpkgs.nixlore.dev>
References: <64359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64359#issuecomment-508901369
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>3. If I run `nixos-rebuild switch` without an armv6l binary cache configured, it tries to rebuild the world, which simply isn't practical on such a feeble processor.
>4. I try to use `--option binary-caches "http://nixos-arm.dezgeg.me/channel"` to specify the binary cache: It fails because the 
>5. As far as I can tell, there's no way to specify `binaryCachePublicKeys` or disable `requireSignedBinaryCaches` on the command line.
>6. I can specify `binaryCachePublicKeys` or disable `requireSignedBinaryCaches` in `/etc/nixos/configuration.nix`, but it won't take effect until I successfully run `nixos-rebuild`

I sometimes copy `/etc/nix`  elsewhere and run (as root) with set `NIX_CONF_DIR=/path/to/copy` and `NIX_REMOTE=`

I guess there is another option, but I am too lazy to find out.
