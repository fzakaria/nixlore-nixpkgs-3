From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pip in virtual env when using venv module from python3.withPackages
Date: Thu, 12 Mar 2020 16:54:19 +0000
Message-ID: <79702.c598296978@nixpkgs.nixlore.dev>
In-Reply-To: <79702@nixpkgs.nixlore.dev>
References: <79702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-598296978
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into this, and I think the reason it won't work is because our Python is wrapped, we exec it. At that point, when it searches for a `pyvenv.cfg` it is unaware of the environment it was in.

I considered using a `pyvenv.cfg` for our Nix Python env, however, that fails because of exactly this.
