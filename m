From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 20 Mar 2016 12:47:57 +0000
Message-ID: <13890.c198923956@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-198923956
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 

> won't adding more stuff to derivations make them even more memory-hungry?

I cannot deny that, but this is probably neglectable anyway.

Also, we had the opportunity of merging https://github.com/NixOS/nix/pull/597 for improving the memory usage, and we have not done it, which probably means that memory is not an important issue after all.

Even if I will keep trying to get improvements to get rid of the `.override` and `.overrideDerivation` functions in the future.  Which should save both memory and time, and make things easier to mutate.
