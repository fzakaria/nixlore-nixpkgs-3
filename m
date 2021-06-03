From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_68: fix build on armv7l
Date: Thu, 03 Jun 2021 04:05:26 +0000
Message-ID: <86532.rc644468233@nixpkgs.nixlore.dev>
In-Reply-To: <86532.rc559521272@nixpkgs.nixlore.dev>
References: <86532@nixpkgs.nixlore.dev> <86532.rc559521272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86532#discussion_r644468233
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/68.nix b/pkgs/development/interpreters/spidermonkey/68.nix
> @@ -17,6 +17,13 @@ in stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>    setOutputFlags = false; # Configure script only understands --includedir
>  
> +  patches = optionals stdenv.isAarch32 [

While true, I feel like there's an argument to be made for avoiding dirtying derivations on platforms that do not need the patch, avoiding the usual staging churn, useless recompiles, etc. It's not like it's a used codepath on those platforms, so the patch could still bitrot even if it applies cleanly! I'd be surprised if this isn't pulled in as part of some obscure hydra job anyway?
