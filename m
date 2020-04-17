From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpleaudio: init at 1.0.4
Date: Fri, 17 Apr 2020 18:58:57 +0000
Message-ID: <85435.rc410413327@nixpkgs.nixlore.dev>
In-Reply-To: <85435.patch.e84d8171fca9@nixpkgs.nixlore.dev>
References: <85435@nixpkgs.nixlore.dev> <85435.patch.e84d8171fca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85435#discussion_r410413327
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpleaudio/default.nix b/pkgs/development/python-modules/simpleaudio/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, alsaLib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "simpleaudio";
> +  version = "1.0.4";

```suggestion
  version = "1.0.4";
  disabled = isPy27;
```
