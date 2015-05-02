From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improvements to the clementine package.
Date: Sat, 02 May 2015 18:33:33 +0000
Message-ID: <7640.c98384579@nixpkgs.nixlore.dev>
In-Reply-To: <7640@nixpkgs.nixlore.dev>
References: <7640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7640#issuecomment-98384579
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it myself with the new Nix expression, and setting `config.clementine.spotify = true` no longer enables Spotify support. But, I also discovered that if you do not enable Spotify at build time, Clementine can download the appropriate Spotify blob for you platform if you are on a Spotify-supported platform. Therefore, there's no reason for us to try to configure Spotify support at build-time, anyway, so I'm going to remove that part.
