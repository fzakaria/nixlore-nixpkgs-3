From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 21:33:14 +0000
Message-ID: <45717.c417113292@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417113292
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth See the note in the OP. Yes, by analogy that's exactly correct: they should also go. But since they are already a shorthand of sorts already, and since they are so popular, I decided not to fight that just yet.

BTW, the virtually unused longer form is:
```nix
lib.systems.inspect.matchAnyAttrs
  (with lib.systems.inspect.patterns; isi686 // isLinux)
  stdenv.hostPlatform
```
which shows how the (some of the patterns) can be combined. (Some of them are lists, some are sets, sigh.)
