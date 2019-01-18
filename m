From: "rhogenson" <rhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texdoc crashing
Date: Fri, 18 Jan 2019 21:19:19 +0000
Message-ID: <54286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54286
X-GitHub-Login: rhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
What happens when I run texdoc:

    user@host ~> texdoc tikz
    [string "/nix/store/9x5lchlazvq333g3hg5568i7w5qzxn0d-t..."]:569: assertion failed!

Instead, I would like it to show me documentation.

When I run texdoc with no argument, it shows the help text, but any argument makes it crash.

### Steps to reproduce
Run texdoc with any argument at all


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev
copying path '/nix/store/4m253khy42mqrv3l3kih6ar75fvi0wl5-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.92, NixOS, 18.09.1898.001b34abcb4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(ray): `""`
 - channels(root): `"nixos-18.09.1898.001b34abcb4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54286
