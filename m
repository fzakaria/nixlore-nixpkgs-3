From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caprice32 : init at unstable-2018-02-10
Date: Fri, 16 Feb 2018 19:13:26 +0000
Message-ID: <35008.rc168845757@nixpkgs.nixlore.dev>
In-Reply-To: <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev> <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008#discussion_r168845757
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  rev = "53de69543300f81af85df32cbd21bb5c68cab61e";
> +  short_rev = "${builtins.substring 0 7 rev}";
> +  name = "${pname}-${version}-${short_rev}";
> +
> +  src = fetchFromGitHub {
> +    owner = "ColinPitrat";
> +    repo  = "caprice32";
> +    rev = "${rev}";

Nit: you can do `inherit rev` here, or at least do `rev = rev` ...
