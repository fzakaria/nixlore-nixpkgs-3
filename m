From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Wed, 01 Mar 2017 13:51:18 +0000
Message-ID: <23282.c283344596@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-283344596
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc: That's what is supposed to happen if, for example, the change in #22987 broke the fetching of cargo dependencies.

Since the cargo dependencies get fetched as a fixed-output derivation, even if you change how the dependencies are fetched, Nix reuses the previously-succeeding fetch and says the build succeeded. It won't try to fetch the dependencies again unless `depsSha256` is also changed.
