From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pip tools
Date: Sun, 12 Mar 2017 18:39:09 +0000
Message-ID: <23801.rc105565156@nixpkgs.nixlore.dev>
In-Reply-To: <23801.patch.a3c03eb11fff@nixpkgs.nixlore.dev>
References: <23801@nixpkgs.nixlore.dev> <23801.patch.a3c03eb11fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23801#discussion_r105565156
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29044,6 +29044,24 @@ EOF
>      };
>    };
>  
> +  first = buildPythonPackage rec {

We have a new policy for python to put python packages into a separate file and only reference them here:

See also:

```
$ chromium "file://$(nix-build --no-out-link doc)//share/doc/nixpkgs/manual.html#contributing-guidelines"
```
