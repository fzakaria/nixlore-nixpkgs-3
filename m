From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vampire: portability fixes
Date: Thu, 05 Jul 2018 14:03:38 +0000
Message-ID: <43071.rc200363649@nixpkgs.nixlore.dev>
In-Reply-To: <43071.r134664171@nixpkgs.nixlore.dev>
References: <43071@nixpkgs.nixlore.dev> <43071.r134664171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43071#discussion_r200363649
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/vampire/fix-apple-cygwin-defines.patch b/pkgs/applications/science/logic/vampire/fix-apple-cygwin-defines.patch
> @@ -0,0 +1,114 @@
> [...]
> +--- a/Minisat/utils/System.cc
> ++++ b/Minisat/utils/System.cc
> +@@ -85,7 +85,7 @@ double Minisat::memUsed() {
> + double Minisat::memUsedPeak(bool) { return memUsed(); }
> +
> +
> +-#elif defined(__APPLE__)
> ++#elif defined(defined(__APPLE__))

Is this `defined(defined(...))` incantation intentional?
