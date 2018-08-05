From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 15:49:06 +0000
Message-ID: <44446.rc207740682@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.cdb3e689f6b3@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.cdb3e689f6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207740682
X-GitHub-Login: dotlambda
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

I think `prometheus_client` was added on purpose: https://github.com/matrix-org/synapse/blob/1241156c82644d5609f45659607a356af5d8fe08/synapse/python_dependencies.py#L59
It's an optional dependecny however. Is there any policy regarding these, @FRidh?
