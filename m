From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Wed, 20 Feb 2019 01:59:13 +0000
Message-ID: <53878.c465388374@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-465388374
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I have [added more thorough comments on that piece of script](https://github.com/msteen/nix-prefetch/blob/master/src/main.sh#L549-L584). This is how I updated the Nixpkgs definition just now: `nix-prefetch 'with import ./. { overlays = []; }; nix-prefetch' --rev ''`. If I update my [`nix-fetch-update`](https://github.com/msteen/nix-update-fetch) project to work with the latest `nix-prefetch`, then it could even have been completely automated.
