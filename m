From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Mon, 12 Nov 2018 17:51:05 +0000
Message-ID: <49807.c437971598@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-437971598
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like some feedback of using `passthru`. Otherwise I do not see anything controversial about this PR.

```nix
...
passthru ={
   jupyterlabExtensions = [ "jupyterlab-datawidgets" "@jupyter-widgets/jupyterlab-manager
" ];
};
...
```

Is the correct way to pass that the package requires an `npm` dependency that cannot be included in the build requirements. Is this a good way to pass these dependencies? This expression is then used to select the necessary extensions to install (`additionallExtensions` is a list of strings of extensions that do not require a python package).

```nix
(pkgs.lib.unique
       ((pkgs.lib.concatMap
           (d: pkgs.lib.attrByPath ["passthru" "jupyterlabExtensions"] [] d)
           buildInputs) ++ additionalExtensions))
```
