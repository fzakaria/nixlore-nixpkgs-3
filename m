From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-store --verify --check-contents
Date: Wed, 21 Jun 2017 16:32:27 +0000
Message-ID: <26744.c310134550@nixpkgs.nixlore.dev>
In-Reply-To: <26744@nixpkgs.nixlore.dev>
References: <26744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26744#issuecomment-310134550
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run `sudo nix-store --repair --verify --check-contents` to fix the contents. Modifications of the nix store can happen through various issues, like cosmic rays, disk corruption, crashes, careless superusers, or an act of god, just to name a few.
It's true that in an ideal world the store hashes always exactly match the contents, and the store is usually read-only, but due to the fact that sometimes someone has to actually write the contents to the store in the first place, there's no way to avoid it being mutable in some way (on your normal nixos).
