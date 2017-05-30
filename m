From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treq: 17.3.1 fixes
Date: Tue, 30 May 2017 06:38:27 +0000
Message-ID: <26222.rc119020720@nixpkgs.nixlore.dev>
In-Reply-To: <26222.patch.50b0e5bfa1ab@nixpkgs.nixlore.dev>
References: <26222@nixpkgs.nixlore.dev> <26222.patch.50b0e5bfa1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26222#discussion_r119020720
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
> @@ -33,13 +33,12 @@ buildPythonPackage rec {
>      trial treq
>    '';
> 
> -  doCheck = false;
> -  # Failure: twisted.web._newclient.RequestTransmissionFailed: [<twisted.python.failure.Failure OpenSSL.SSL.Error: [('SSL routines', 'ssl3_get_server_certificate', 'certificate verify failed')]>]
> +  patchPhase = ''

Please always use `postPatch` when adding additional patching. That way, one can still pass in `patches`.
