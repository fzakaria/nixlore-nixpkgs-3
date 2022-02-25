From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extras_require in python packages
Date: Fri, 25 Feb 2022 12:52:52 +0000
Message-ID: <62833.c1050827651@nixpkgs.nixlore.dev>
In-Reply-To: <62833@nixpkgs.nixlore.dev>
References: <62833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62833#issuecomment-1050827651
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen some bad things happening because we don't have a good way for this right now (example https://github.com/NixOS/nixpkgs/pull/115360).

Possible solution is one defines a `passthru.extras.${extra} = packages;`. A dependent could then do something like `propagatedBuildInputs = [ ... pkg ] ++ pkg.extras.${extra};` or append the extras in `withPackages` when building an env. Alternatively, the Python builder would provide a minimal derivation for each extra containing the `propagated-build-inputs` file.
