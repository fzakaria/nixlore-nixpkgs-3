From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Sat, 16 May 2020 12:02:49 +0000
Message-ID: <44426.c629635102@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-629635102
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > if the interpreter package pulled in the package set instead of producing it
> 
> But, having the `overrides` is enough:
> 
> `overlay_a.nix`:
> 
> ```
> self: super: {
>   pythonOverrides = selfPython: superPython: {
>     py.overridePythonAttrs (oldAttrs: {
>       pname = "foo";
>     });
>   };
>   python36 = python36.pkgs.override { packageOverrides = pythonOverrides; };
> }
> ```
> 
> `overlay_b.nix`:
> 
> ```
> self: super: {
>   pythonOverrides = lib.composeExtensions (selfPython: superPython: {
>     pytest.overridePythonAttrs (oldAttrs: {
>       pname = "foobar";
>     });
>   }) super.pythonOverrides;
> }
> ```
> 
> (not tested)

Thanks, with this i got it working. Though, it needed a few modifications to work. Here the corrected version in case anyone needs it:

`overlay_a.nix`:
```nix
self: super: {
  pythonOverrides = selfPython: superPython: {
    py = superPython.py.overridePythonAttrs (oldAttrs: {
      pname = "foo";
    });
  };
}
```
`overlay_b.nix`:
```nix
self: super: rec {
  pythonOverrides = self.lib.composeExtensions super.pythonOverrides (selfPython: superPython: {
    pytest = superPython.pytest.overridePythonAttrs (oldAttrs: {
      pname = "foobar";
    });
  });
  python36 = super.python36.override { packageOverrides = pythonOverrides; };
}
```
