From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [printing] Add PPD driver for Dell-MFP-Laser-3115cn
Date: Tue, 23 Jun 2026 17:57:26 +0000
Message-ID: <27204.c4782014390@nixpkgs.nixlore.dev>
In-Reply-To: <27204@nixpkgs.nixlore.dev>
References: <27204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27204#issuecomment-4782014390
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This never got a dedicated package, but the 3115cn is PostScript-capable and almost certainly already works via the generic PPD databases nixpkgs ships — services.printing.drivers = [ pkgs.gutenprint ]; (or foomatic-db), then pick the model.

If a dedicated package is still wanted, the supported route is a small PR fetching Dell's driver via fetchurl (see pkgs/by-name/de/dell-530cdn/package.nix), rather than committing an uploaded .ppd. Closing as stale — happy to reopen if someone wants to take that on.
