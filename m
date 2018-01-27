From: "dispanser" <dispanser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vim-plugins: vim-ensime python dependencies not available
Date: Sat, 27 Jan 2018 19:25:47 +0000
Message-ID: <34340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34340
X-GitHub-Login: dispanser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to customize vim using the following snippet in user config (minimal config):

```nix
{
  packageOverrides = pkgs_: with pkgs_;  {

    test-ensime = vim_configurable.customize {
		vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
			start = [ ensime-vim ];
		};
		name = "test-ensime";
	};
  };
}
```
when starting the editor (`vim-ensime`):

```
[ensime] A dependency is missing, please `pip2 install sexpdata websocket-client` and restart 
```

My local nixkgs checkout contains the following in `pkgs/misc/vim-plugins/default.nix`:
```
  ensime-vim = buildVimPluginFrom2Nix { # created by nix#NixDerivation
    name = "ensime-vim-2017-08-27";
    src = fetchgit {
      url = "https://github.com/ensime/ensime-vim";
      rev = "d992b971a84afdfb2d99896d8aed537030e09a80";
      sha256 = "1rhrq3zplvpyli1ymqjmhq91p61ixpjz1v5xf68nvq4ax50nl45z";
    };
    dependencies = ["vimproc" "vimshell" "self" "forms"];
    pythonDependencies = with pythonPackages; [ sexpdata websocket_client ];
  };
```
It seems the python dependencies are not picked up, or I've misunderstood the
configuration process (I've been following https://nixos.wiki/wiki/Vim_plugins)			   


### Steps to reproduce

install vim-ensime using the nix expression above.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 17.09.2853.b222a0713f4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2853.b222a0713f4"`
 - channels(pi): `"nixos-18.03pre125026.f607771d0f5"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34340
