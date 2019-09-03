From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.trezor_agent: adding buildInputs required for GPG
Date: Tue, 03 Sep 2019 21:47:41 +0000
Message-ID: <67988.rc320492463@nixpkgs.nixlore.dev>
In-Reply-To: <67988.patch.718ccddf32a7@nixpkgs.nixlore.dev>
References: <67988@nixpkgs.nixlore.dev> <67988.patch.718ccddf32a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67988#discussion_r320492463
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor_agent/default.nix b/pkgs/development/python-modules/trezor_agent/default.nix
> @@ -19,13 +21,13 @@ buildPythonPackage rec{
>      sha256 = "e82bf000c1178b1a7612f2a90487eb34c6234d2edb15dc8e310ad875d8298690";
>    };
>  
> -  propagatedBuildInputs = [ trezor libagent ecdsa ed25519 mnemonic keepkey semver ];
> +  propagatedBuildInputs = [ trezor libagent ecdsa ed25519 mnemonic keepkey semver wheel pinentry ];

generally wheel isn't needed after installation.
```suggestion
  nativeBuildInputs = [ wheel ];
  propagatedBuildInputs = [ trezor libagent ecdsa ed25519 mnemonic keepkey semver pinentry ];
```
