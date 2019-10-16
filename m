From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cetch: init at 071796f
Date: Wed, 16 Oct 2019 23:39:05 +0000
Message-ID: <71265.rc335755668@nixpkgs.nixlore.dev>
In-Reply-To: <71265.patch.ee11fd7abaa1@nixpkgs.nixlore.dev>
References: <71265@nixpkgs.nixlore.dev> <71265.patch.ee11fd7abaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71265#discussion_r335755668
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cetch/default.nix b/pkgs/tools/misc/cetch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
> +  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A fast, highly customizable system info script written in C";
> +    homepage = https://github.com/trvv/cetch;

Hmmm, the homepage and the `fetchFromGitHub` owner do not match.

I get that your fork looks more up-to-date than `trvv`'s, but I am unsure as if yours should be included in NixOS/nixpkgs instead of the original.

Better wait for a maintainer's opinion.
