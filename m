From: "clample" <clample@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing unfree with nix-env -i <package> -f <somefile> does not display the unfree warning
Date: Thu, 22 Mar 2018 20:34:50 +0000
Message-ID: <22669.c375448484@nixpkgs.nixlore.dev>
In-Reply-To: <22669@nixpkgs.nixlore.dev>
References: <22669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22669#issuecomment-375448484
X-GitHub-Login: clample
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across a similar issue trying to install a package with `nix-env`. The `error: selector <package> matches no derivations` message made me think that it wasn't available on my channel or that something else was wrong.

After adding the package to my `configuration.nix` file and running `nix-rebuild switch`, the error was much clearer:
```
[root@nixos:~/home]# nixos-rebuild switch
building Nix...
building the system configuration...
error: Package ‘zoom-us-2.0.106600.0904’ in /nix/store/899686bjanxj3wj8q0gfmzcdwmhx2n53-nixos-18.03pre130932.cc4677c36ee/nixos/pkgs/applications/networking/instant-messengers/zoom-us/default.nix:96 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
Maybe the `nix-env` command can be updated to return an error message similar to this `nix-rebuild` messsage?
