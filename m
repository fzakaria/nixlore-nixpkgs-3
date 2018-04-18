From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Names of Language Specific Packages (such as nodePackages)
Date: Wed, 18 Apr 2018 05:27:43 +0000
Message-ID: <30785.c382266423@nixpkgs.nixlore.dev>
In-Reply-To: <30785@nixpkgs.nixlore.dev>
References: <30785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30785#issuecomment-382266423
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea. I don't bother with `nodePackages`.

Important to note is that there are two things:
1. what `nix-env` shows
2. what `hydra` builds

Having `recurseIntoAttrs` will right away make them available for `nix-env`. For Hydra, `recurseIntoAttrs` is needed, and the top-level attribute needs to be added to a job.
