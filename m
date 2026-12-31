From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 11:46:09 +0000
Message-ID: <581672.c8253066046@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#issuecomment-8253066046
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231114609.nPvxhBj_08TWBXPVjE-2GjVAhwF6Nqwd1tEy097z5r8@z>

I agree that env vars are simpler for both us and the user as it is closer to the Unpackerr docs, even though direct env vars aren't as Nix-idiomatic as a tree structure. 

One last thing from me, should there be env var validation? This isn't a rhetorical question, I'd like your opinions this. Validation would need extra work from maintainers and might restrict some arcane config someone might have.  
On the other hand validation might save someone from a broken config. I don't have the time right now to test right now but a chatbot says that a invalid env var would report a warning in systemd, so it should be debuggable.

Otherwise **looks** good to me, but I'll try to actually run it sometime before accepting.
