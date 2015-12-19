From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Sat, 19 Dec 2015 15:07:10 +0000
Message-ID: <11750.c165995171@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165995171
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the benefit of future readers, I find that
```
diff -Nua <(nix-store -qR $(nix-instantiate -A emacsPackagesNg.anzu) | sort) \
  <(nix-store -qR $(nix-instantiate -A emacsPackagesNg.melpaPackages.anzu) | sort)
```
gives a better picture of the difference between `buildInputs`.
