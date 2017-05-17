From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nikola: init at 7.8.4
Date: Wed, 17 May 2017 10:45:56 +0000
Message-ID: <25849.c302054108@nixpkgs.nixlore.dev>
In-Reply-To: <25849@nixpkgs.nixlore.dev>
References: <25849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25849#issuecomment-302054108
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine while Nikola is indeed used as an application, I could very well imagine that users want to use it in conjunction with libraries that may be available only on certain Python python versions. This is also why `pelican` e.g. is inside `python-packages.nix`. Therefore, I recommend using `buildPythonPackage` and putting it in `python-modules` and calling it from `python-packages.nix`.

Regarding the extra dependencies. These are only Python libraries, right? In that case they can just use `nix-shell` or `python.withPackages` or `python.buildEnv`.
