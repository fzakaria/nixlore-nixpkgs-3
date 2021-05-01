From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Sat, 01 May 2021 17:03:54 +0000
Message-ID: <72964.c830662543@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-830662543
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * it is a big red warning when passing tests. I immediatly assume that something with the test subject is wrong as opposed to the test instrumentalization, since this is what I'm on the lookout when running tests. My brain immediatly goes in high alert in search for an error in the test subject. It's a context mismatch.

Since I'm in fact the one responsible for this, let me explain why it looks the way it does:

* I mainly wanted a flag to quickly turn off linting for writing tests (hence the short, probably suboptimal name) because linting for each new `nix-build` significantly slowed down my dev cycle. The warning exists to make sure that nobody forgets to remove this before committing to `nixpkgs`.
* I used `lib.warn` to print a warning to remain consistent with *any other* thing in `nixpkgs` that decides to warn about anything during evaluation. The function is defined in `lib/trivial.nix` and basically does a `builtins.trace` and adds the ANSI color code for red in front of the message. So if we want to change the color, we should do it directly there, otherwise it would be inconsistent IMHO.
* Regarding the name: one objective for me is (still) that it has to be rather short. But I agree that without sufficient context it can be kinda confusing. May I ask if you have a better suggestion? At the bottom of https://nixos.org/manual/nixos/stable/#sec-writing-nixos-tests is also a short explanation (but now that I re-read it, it entirely misses the fact that it disables python linting). Apart from that, is there anything else to improve?
