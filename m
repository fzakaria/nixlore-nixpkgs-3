From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The LLVM man pages change is miserable
Date: Thu, 22 Jun 2017 15:01:41 +0000
Message-ID: <26756.c310407106@nixpkgs.nixlore.dev>
In-Reply-To: <26756@nixpkgs.nixlore.dev>
References: <26756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26756#issuecomment-310407106
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra would be kind of cool if we could pretend to be an output of a derivation so the existing machinery would work seamlessly with it (i.e., it would show up in `outputs`), even though it's a `passthru` attribute. Seems like it could be a cute Nix feature. Something like `fakeOutputs = { man = mkDerivation ...; }` and `fakeOutputs` would behave like `passthru` but show up in `outputs`.
