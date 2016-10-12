From: "civodul" <civodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Populate LD_LIBRARY_PATH to load shared libraries
Date: Wed, 12 Oct 2016 20:06:49 +0000
Message-ID: <19493.c253323325@nixpkgs.nixlore.dev>
In-Reply-To: <19493@nixpkgs.nixlore.dev>
References: <19493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19493#issuecomment-253323325
X-GitHub-Login: civodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eelco Dolstra notifications@github.com skribis:

> Hm, this makes having `guile` as a dependency potentially very invasive, since suddenly you end up with every `lib` directory in every dependency in `LD_LIBRARY_PATH`. That can cause problems if there are any collisions between RPATH entries and `LD_LIBRARY_PATH`...

Indeed, it’s best and more idiomatic in Nix and Guix to simply hardcode
the shared library file name in the module that does ‘load-extension’.

Ludo’.
