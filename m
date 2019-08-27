From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit: 1.18.1 -> 1.18.2
Date: Tue, 27 Aug 2019 16:13:17 +0000
Message-ID: <67509.c525373932@nixpkgs.nixlore.dev>
In-Reply-To: <67509@nixpkgs.nixlore.dev>
References: <67509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67509#issuecomment-525373932
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer `nix-review` should not use `nix-shell` but `nix run` instead. That way the Python hook is not ran. Ignoring `PYTHONPATH` in our wrappers can be done but should we. The env vars `PYTHONPATH`, `PYTHONHOME`, PYTHONNOUSERSITE` mess with the hardness of our builds, yet they are Python features.
