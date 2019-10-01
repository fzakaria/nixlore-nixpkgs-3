From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Tue, 01 Oct 2019 14:38:40 +0000
Message-ID: <70055.rc330095205@nixpkgs.nixlore.dev>
In-Reply-To: <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r330095205
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "qds_sdk";
> +  version = "1.12.0";
> +
> +  # pypi does not contain tests, using github sources instead
> +  src = fetchFromGitHub {
> +    owner = "qubole";
> +    repo = "qds-sdk-py";
> +    rev = version;

Looking at the [releases on GitHub](https://github.com/qubole/qds-sdk-py/releases), it seems to be called `V1.12.0` instead of `1.12.0`.

```suggestion
    rev = "V${version}";
```
