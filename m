From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Sat, 31 Mar 2018 11:01:52 +0000
Message-ID: <38028.c377684936@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377684936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When applications require overriding libraries, then the overriding should be done inside the expression, not in `all-packages.nix`. For deep overrides it is necessary to the package set of `python`. That's eventually why we should not use `pythonPackages.callPackage` for applications.
