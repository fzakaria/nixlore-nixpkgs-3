From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 16:03:40 +0000
Message-ID: <44446.rc207741087@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207740682@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207740682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207741087
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -20,45 +20,45 @@ let
> [...]
>      ./matrix-synapse.patch
>    ];
>  
> -  propagatedBuildInputs = with pythonPackages; [
> +  propagatedBuildInputs = with python2Packages; [
>      blist canonicaljson daemonize dateutil frozendict pillow pyasn1
>      pydenticon pymacaroons-pynacl pynacl pyopenssl pysaml2 pytz requests
> -    signedjson systemd twisted ujson unpaddedbase64 pyyaml prometheus_client

It's up to the maintainers to decide what to include and what not.
