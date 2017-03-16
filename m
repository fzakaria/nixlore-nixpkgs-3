From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zeep: init at 1.1.0
Date: Thu, 16 Mar 2017 16:36:19 +0000
Message-ID: <23934.rc106467720@nixpkgs.nixlore.dev>
In-Reply-To: <23934.patch.0a2ea18e85e1@nixpkgs.nixlore.dev>
References: <23934@nixpkgs.nixlore.dev> <23934.patch.0a2ea18e85e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23934#discussion_r106467720
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32014,6 +32014,40 @@ EOF
>    yenc = callPackage ../development/python-modules/yenc {
>    };
>  
> +  zeep = buildPythonPackage rec {

We have a new policy for python to put python packages into a separate file and only reference them here:

See also:

```
$ chromium "file://$(nix-build --no-out-link doc)//share/doc/nixpkgs/manual.html#contributing-guidelines"
```
