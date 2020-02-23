From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Sun, 23 Feb 2020 18:56:18 +0000
Message-ID: <80907.c590103450@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-590103450
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This year, I've seen two people set stateVersion to "unstable" or "nixos-unstable", which would be caught by this with an out-of-bounds error from versions.minor. Not great, but better than silently accepting it, as NixOS currently does. I might add better error handling later.
