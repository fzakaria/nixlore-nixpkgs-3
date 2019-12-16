From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install xonsh modules
Date: Mon, 16 Dec 2019 19:03:28 +0000
Message-ID: <75786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75786
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

To install extensions in the [xonsh](https://xon.sh/) shell, according to [the documentation](https://xon.sh/tutorial_xontrib.html), you run `xontrib z`, where `z` is the name of the extension you want to install. Running that gives: 

```
The following xontribs are enabled but not installed: 
   z
To install them run 
    xpip install xontrib-z

```

However, running `xpip` fails on NixOS with: 

`/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/bin/python3.7: No module named pip
`

It'd be great if this command worked as expected. But even better, it'd be great to have the Xontribs (xonsh extensions) installable via nix, too, somehow. You can list them with `pip search xontrib`, so they're just python modules. Someone with more nix-fu than I could probably make an option `programs.xonsh.plugins` that could install those python modules, such that `programs.xonsh.plugins = [ z simplejump shedule ];` would install the python modules `xontrib-schedule`, `xontrib-simplejump`, and `xontrib-z`. 

### Steps to reproduce

1. Install `xonsh`
2. Run `xpip`, either with or without arguments. 
3. Notice that it fails, and you can't install a xonsh extension. 

## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.14, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(jon): `"home-manager, nixpkgs-20.03pre203529.e8f2764fe8d"`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/home/jon/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75786
