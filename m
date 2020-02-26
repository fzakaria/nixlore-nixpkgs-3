From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Wed, 26 Feb 2020 17:45:32 +0000
Message-ID: <80907.c591553763@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-591553763
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I agree that this makes it harder to understand what's happening. A nix repl session will quickly clear that up, but it's still weird and confusing.

Changes to stateVersion are still possible, and don't need to use this encoding at all.

It felt very wrong to add NixOS-specific things to lib, but I was encouraged to do so anyway. There is also `utils`, where these functions might live.
