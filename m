From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 17 Dec 2019 09:49:09 +0000
Message-ID: <65690.c566466215@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-566466215
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp if you still care, I've tried to rewrite containers as proper submodules. See https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-563167497 for details and discussion. It had no performance gain compared to current solution.

@davidak I think things should be much better with default containers after https://github.com/NixOS/nixpkgs/pull/75659 is merged. Instantiation on my machine is 1.2s per container.

(The build of container definitely takes more time, but if nothing had changed then you only spend time in instantiation)
