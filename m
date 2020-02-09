From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 11:45:16 +0000
Message-ID: <79115.c583835732@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583835732
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frankly, referring to _plugins_ not supporting _WebExtensions_ API (Firefox 52 has _both_ plugins and extensions and these are different things) does not make this removal look like something actually considered from the point of view of usefulness of FF52 without using it for public internet (like to keep all ScrapBook contents in the original extension, and for localnet stuff).

So, basically for FF ESR 52 there is no reasoned motivation given why not «mark insecure and set hydraPlatforms to empty»; probably moving the expression to 52.nix and cleaning the `default.nix`.

Removing `ffVersion` looks hostile to overlays without noticeable benefit. Nixpkgs was never good at overridability, but this is just making it worse.

Could we please have an RFC on the topic of removal packages with unreplaced use-case and removal of customisability? I want to be able to predict what to expect over time given that I have some packages installed with zero upstream activity (but written well enough to be better software than a typical release of «maintained» things)…
