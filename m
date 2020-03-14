From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current setup of IPFS_PATH is inconvenient.
Date: Sat, 14 Mar 2020 13:44:00 +0000
Message-ID: <82580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82580
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Right now [IPFS_PATH is only set for the system-wide IPFS binary](https://github.com/NixOS/nixpkgs/blob/d88389048fc3dbac62391fb1401215152af0b57b/nixos/modules/services/network-filesystems/ipfs.nix#L22-L27). This means that any derivation which depends on IPFS will not be able to access the system daemon because they will use the unwrapped IPFS binary.

**To Reproduce**
Steps to reproduce the behavior:

```nix
{
  services.ipfs.enable = true;
}
```

```console
# System IPFS from services.ipfs.enable
% ipfs resolve /ipfs/QmWiN35BddgRT6QRHXLaYZPW7XSDup8HEcP7YwRj93ickV
/ipfs/QmWiN35BddgRT6QRHXLaYZPW7XSDup8HEcP7YwRj93ickV
% nix-env -i ipfs # Install raw package.
% exec $SHELL # Refresh PATH cache.
% ipfs resolve /ipfs/QmWiN35BddgRT6QRHXLaYZPW7XSDup8HEcP7YwRj93ickV
Error: no IPFS repo found in /home/kevincox/.ipfs.
please run: 'ipfs init'
% nix-env -e ipfs # Back to wrapper version.                                
uninstalling 'ipfs-0.4.15'
% exec $SHELL # Refresh PATH cache.                             
% ipfs resolve /ipfs/QmWiN35BddgRT6QRHXLaYZPW7XSDup8HEcP7YwRj93ickV
/ipfs/QmWiN35BddgRT6QRHXLaYZPW7XSDup8HEcP7YwRj93ickV
```

**Expected behavior**
Services should be able to access IPFS even if they explicitly depend on IPFS.

**Metadata**

```console
% nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.51 MiB download, 8.12 MiB unpacked):
  /nix/store/gpqxwl33qdqp9dfikbxpc2g8s45bs4f2-bash-interactive-4.4-p19-dev
  /nix/store/jxqg7msw2kbrd6d3pi23v3agjwqg812f-readline-7.0p5
  /nix/store/p7rjadh5bnnlazlpl40flqri33zmd03b-bash-interactive-4.4-p19-man
  /nix/store/pll7cx1xi5n4vqs8xwv3zr2j41f82wic-nix-info
  /nix/store/wv7zrk5bqs6sn5v31a286aca6402qphw-bash-interactive-4.4-p19-info
  /nix/store/xhcy0s61pg1bvmndbhscqn2jlzh5bvnn-bash-interactive-4.4-p19
  /nix/store/yalprvyjh4layjwn5yv8dc158mnh3n4p-bash-interactive-4.4-p19-doc
copying path '/nix/store/yalprvyjh4layjwn5yv8dc158mnh3n4p-bash-interactive-4.4-p19-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/wv7zrk5bqs6sn5v31a286aca6402qphw-bash-interactive-4.4-p19-info' from 'https://cache.nixos.org'...
copying path '/nix/store/p7rjadh5bnnlazlpl40flqri33zmd03b-bash-interactive-4.4-p19-man' from 'https://cache.nixos.org'...
copying path '/nix/store/pll7cx1xi5n4vqs8xwv3zr2j41f82wic-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/jxqg7msw2kbrd6d3pi23v3agjwqg812f-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/xhcy0s61pg1bvmndbhscqn2jlzh5bvnn-bash-interactive-4.4-p19' from 'https://cache.nixos.org'...
copying path '/nix/store/gpqxwl33qdqp9dfikbxpc2g8s45bs4f2-bash-interactive-4.4-p19-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.09pre216412.04d6123309f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- ipfs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82580
