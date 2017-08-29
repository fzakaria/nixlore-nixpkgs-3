From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.withPackages: ignore collisions
Date: Tue, 29 Aug 2017 07:36:02 +0000
Message-ID: <28666.c325580484@nixpkgs.nixlore.dev>
In-Reply-To: <28666@nixpkgs.nixlore.dev>
References: <28666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28666#issuecomment-325580484
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am strongly against this:
- Collisions can indicate a (serious) problem;
- The only legit case for ignoring collisions that I can think of is Python 2 namespace packages, and in that case one can use `python.buildEnv.override`.

In your case you seem to be installing a package as part of your environment that has a run-time dependency on `pytest`, and likely a different version than the one you are explicitly adding to the env.
