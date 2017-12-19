From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build of 3 perl packages with ld-is-cc-hook
Date: Tue, 19 Dec 2017 13:56:49 +0000
Message-ID: <32830.c352758852@nixpkgs.nixlore.dev>
In-Reply-To: <32830@nixpkgs.nixlore.dev>
References: <32830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32830#issuecomment-352758852
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are harmful cases, because `-Wl,` is needed for ld flags. In this scenario, my ultimate goal would be to always build libstdc++ in its own derivation and have be a regular dependency rather than something specially treated by the wrapper scripts. Then `ld` would work fine.
