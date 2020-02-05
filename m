From: "dukebarman" <dukebarman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install hardware.parallels.package
Date: Wed, 05 Feb 2020 15:10:47 +0000
Message-ID: <79280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79280
X-GitHub-Login: dukebarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Take an error:

```
building Nix...
building the system configuration...
error: The option value `hardware.parallels.package' in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/parallels-guest.nix' is not of type `package'.
(use '--show-trace' to show detailed location information)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Add to `configuration.nix`:
```
nixpkgs.config.allowUnfree = true;
hardware.parallels.enable = true;
```
2. `nixos-rebuild switch`


**Expected behavior**
Installed parallels tools

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (41.05 MiB download, 174.14 MiB unpacked):
  /nix/store/0hr45a0pzlh51hhcgynmfjpzff9d3ddv-binutils-2.31.1
  /nix/store/24l5rfm2xhqkx96jvq0rg8pplb89b9hv-gcc-8.3.0
  /nix/store/28ad36blb1ar2lbccamxnwf9mwb3nn3h-expand-response-params
  /nix/store/2n8wj6qh69c5mkc87mhfa74qip5gb86p-binutils-wrapper-2.31.1
  /nix/store/8x3lspbpjlm5wpwg3zb2qiksrxblsnax-gcc-wrapper-8.3.0
  /nix/store/fldkzixl4ascrrg1cs3j229gn6b9xxiw-patchelf-0.9
  /nix/store/k7vxqz5y3h6f73i4nhy2dp539kxcfi6r-bash-interactive-4.4-p23-dev
  /nix/store/lrnpy7nv1rrigc4d62fiwr4wkryimzxr-linux-headers-4.19.16
  /nix/store/qwm593x9sxd48vz09s523qi4zywfhsks-glibc-2.27-dev
  /nix/store/v28wx4y2mq5y0i6r2n4yfw71lqvz7wxz-stdenv-linux
copying path '/nix/store/k7vxqz5y3h6f73i4nhy2dp539kxcfi6r-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0hr45a0pzlh51hhcgynmfjpzff9d3ddv-binutils-2.31.1' from 'https://cache.nixos.org'...
copying path '/nix/store/28ad36blb1ar2lbccamxnwf9mwb3nn3h-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/lrnpy7nv1rrigc4d62fiwr4wkryimzxr-linux-headers-4.19.16' from 'https://cache.nixos.org'...
copying path '/nix/store/fldkzixl4ascrrg1cs3j229gn6b9xxiw-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/qwm593x9sxd48vz09s523qi4zywfhsks-glibc-2.27-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2n8wj6qh69c5mkc87mhfa74qip5gb86p-binutils-wrapper-2.31.1' from 'https://cache.nixos.org'...
copying path '/nix/store/24l5rfm2xhqkx96jvq0rg8pplb89b9hv-gcc-8.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8x3lspbpjlm5wpwg3zb2qiksrxblsnax-gcc-wrapper-8.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v28wx4y2mq5y0i6r2n4yfw71lqvz7wxz-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.09.741.dbad7c7d59f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79280
