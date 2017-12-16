From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sat, 16 Dec 2017 03:00:10 +0000
Message-ID: <32732.c352156103@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352156103
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a continuous integration system that knows how to download sources from private webservers? How does it do so?

Adding a username and password to each url does not cause rebuilds as long as the output name is the same, which can be set in the `name` attribute of `fetchurl` and other fetchers.

If you can not store credentials in the nix store but also want sandboxed builds, the only option I know is `impureEnvVars` (see Nix manual and examples in Nixpkgs).

You may also set up a proxy that will add authentication to the unauthenticated requests and enable it with `http_proxy` env var.
