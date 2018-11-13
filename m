From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DNS resolutions with NixOS + NetworkManager
Date: Tue, 13 Nov 2018 03:55:22 +0000
Message-ID: <50290.c438125019@nixpkgs.nixlore.dev>
In-Reply-To: <50290@nixpkgs.nixlore.dev>
References: <50290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50290#issuecomment-438125019
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some problems I've hit is edns (extended dns) being the default in nixos while being blocked by certain routers (but it would block everything). 
The other source can be a driver problem. DNS resolution sometimes intermittently fail on my 2012 macbook as error messages appear in logs. Do you see anything unusual in `journalctl -b0` ? You can also increase NM's verbosity (see man configuration.nix on how to do it)
