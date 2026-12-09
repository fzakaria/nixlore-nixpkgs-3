From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 17:05:39 +0000
Message-ID: <599679.rc4860469304@nixpkgs.nixlore.dev>
In-Reply-To: <599679.rc4860060827@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev> <599679.rc4860060827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679#discussion_r4860469304
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209170539.Gp-_zr6bk1dxlgexAGsxLvDDLSQgqhYsmRhWSHRX6WY@z>

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
> @@ -39,6 +39,9 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "pyliblo3" ];
>  
> +  # The unit tests bind UDP and TCP sockets.
> +  __darwinAllowLocalNetworking = true;

nixpkgs-review was ran before that change, so yeah it is a fix for the failure
