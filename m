From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Thu, 02 Jan 2020 01:30:41 +0000
Message-ID: <39634.c570100529@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-570100529
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively define a separate derivation for `netcat-libressl` as follows:

```
  # Hack around nix-env's inability to install outputs that are not in
  # outputsToInstall: nc(1) is in the "nc" output of the libressl package, but
  # "nc" is not in the outputsToInstall
  stdenv.mkDerivation {
    pname = "netcat-libressl";
    version = libressl.version;
    unpackPhase = "true";
    installPhase = ''
      mkdir $out
      cp -r ${libressl.nc}/* $out
    '';
  }
```

This makes it clearer which version of netcat it actually is, and where netcat is coming from when running `nix-env -q`.
