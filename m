From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: munin-node.extraPlugins internAndFixPlugins breaks already "fixed" plugins
Date: Mon, 27 Apr 2020 14:19:12 +0000
Message-ID: <86130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86130
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

services.munin-node.extraPlugins = {
  http_load_https_github_com = "${pkgs.munin}/lib/plugins/http_loadtime";
}

the http_loadtime plugin is already "fixed" and works
but using it again in extraPlugins tries to "fix" it again
and breaking it instead
shebang is substituted to nonsense

e.g. 
#!/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/bin/sh
becomes
#!/nix/store/rm1hz1lybxangc8sdl7xvzs5dcvigvf7-bash-4.4-p23/run/current-system/sw/bin/sh

the sed command is wrong

      find . -type f -exec sed -E -i '
        s,(/usr)?/s?bin/,/run/current-system/sw/bin/,g
      ' '{}' '+'


**Expected behavior**

it should not substitute paths to /nix/store/

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.115, NixOS, 19.09.2469.e6d222fc0dd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/nix/store/87qhv3hpca147n6l58k1z58h2wi97akn-c3ilr85kwjiiq4xi6x0grj6sswqglrm4-source`

standard 19.09.2469.e6d222fc0dd (Loris) nixpkgs

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86130
