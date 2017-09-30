From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Sat, 30 Sep 2017 14:52:01 +0000
Message-ID: <29954.c333313493@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#issuecomment-333313493
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out` is never expanded by Nix. `${out}` would have been expanded if it were defined, but it never is.  In scripts `$out` is expanded by Bash, but `makeFlags` are not processed as a script. They are passed literally to `make`, and then`make` initializes its variables from the environment, and evaluates `$(var)` into the value of its variable `var`.
