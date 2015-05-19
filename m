From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellng: Cannot enter a build environment for GTK3
Date: Tue, 19 May 2015 14:00:40 +0000
Message-ID: <7904.c103507351@nixpkgs.nixlore.dev>
In-Reply-To: <7904@nixpkgs.nixlore.dev>
References: <7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7904#issuecomment-103507351
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that if you use `.env`, `propagatedNativeBuildInputs` from dependencies don't get added to your `PATH`. `gthread-2.0` (in `pkgconfig`) is meant to be propagated from `glib` (the Haskell library).
