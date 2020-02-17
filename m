From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3ipc: 1.6.0 -> 2.1.1
Date: Mon, 17 Feb 2020 02:54:31 +0000
Message-ID: <78783.rc379967151@nixpkgs.nixlore.dev>
In-Reply-To: <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
References: <78783@nixpkgs.nixlore.dev> <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78783#discussion_r379967151
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -1,24 +1,33 @@
> [...]
>    src = fetchFromGitHub {
>      owner  = "acrisci";
>      repo   = "i3ipc-python";
>      rev    = "v${version}";
> -    sha256 = "0sb525wvwcnikjaqzha94xr97r1gjys30csmaj17swlxgyczxvq5";
> +    sha256 = "10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk";
>    };
> +  propagatedBuildInputs = [ enum-compat pytest ];

```
REQUIRED = ['enum-compat', 'python-xlib']
```
xlib isn't even packaged yet
```suggestion
  propagatedBuildInputs = [ enum-compat python-xlib ];
```
