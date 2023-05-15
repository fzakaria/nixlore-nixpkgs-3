From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Mon, 15 May 2023 21:11:25 +0000
Message-ID: <44426.c1548585421@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-1548585421
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you change the `awscli2` definition to use `overrideScope` instead it can now be properly overriden from an overlay.
> 
> ```nix
> # awscli2.nix
> let
>   pypkgs = python3.pkgs.overrideScope
>     (self: prev: {
>       awscrt = prev.awscrt.overridePythonAttrs (oldAttrs: rec {
>         version = "0.13.11";
>         src = self.fetchPypi {
>           inherit (oldAttrs) pname;
>           inherit version;
>           sha256 = "sha256-Yx3I3RD57Nx6Cvm4moc5zmMbdsHeYiMghDfbQUor38E=";
>         };
>       });
>     });
> in
> ```
> 
> ```nix
> # overlay.nix
> self: prev: {
>   python3 = prev.python3 // {
>     pkgs = prev.python3.pkgs.overrideScope (self: prev: {
>       pyopenssl = prev.pyopenssl.overrideAttrs (_: { meta.broken = false; });
>       twisted = prev.twisted.overridePythonAttrs (_: { doCheck = false; });
>     });
>   };
> }
> ```
> 
> I don't currently see any examples in `nixpkgs` of using overrideScope with python packages, but it looks like it works.

This doesn't seem to work for me. I have the following overlay applied to nixpkgs
```nix
final: prev: {
  python3 = prev.python3 // {
    pkgs = prev.python3.pkgs.overrideScope (python-final: python-prev: {
      solidpython2 = python-final.callPackage ./solidpython2.nix { };
    });
  };
}
```
where `solidpython2.nix` is somethig like
```nix
{ buildPythonPackage, fetchPypi }:
buildPythonPackage rec {
  ............
}

```

and then I have this
```nix
{
  environment.systemPackages = with pkgs; [
    blah
    blah
    
    (python3.withPackages (ps: with ps; [
      blah
      blah
      solidpython2
    ]))
  ];
}
```
which ends in `error: undefined variable 'solidpython2'`.
