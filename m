From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.qds_sdk: init at 1.12.0
Date: Mon, 30 Sep 2019 18:30:39 +0000
Message-ID: <70055.rc329724070@nixpkgs.nixlore.dev>
In-Reply-To: <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
References: <70055@nixpkgs.nixlore.dev> <70055.patch.f2a1d489898e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70055#discussion_r329724070
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qds_sdk/default.nix b/pkgs/development/python-modules/qds_sdk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = true;
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ requests boto six urllib3 inflection];
> +
> +  meta = with lib; {
> +    description = "A Python module that provides the tools you need to authenticate with, and use the Qubole Data Service API";
> +    homepage = https://github.com/qubole/qds-sdk-py;

```suggestion
    homepage = "https://github.com/qubole/qds-sdk-py";
```

Ref: https://github.com/NixOS/rfcs/pull/45
