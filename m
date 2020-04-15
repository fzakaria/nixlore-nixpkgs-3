From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please backport ghc-8.8.3 into release-19.03
Date: Wed, 15 Apr 2020 19:42:58 +0000
Message-ID: <85100.c614242811@nixpkgs.nixlore.dev>
In-Reply-To: <85100@nixpkgs.nixlore.dev>
References: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100#issuecomment-614242811
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I've upgraded to 20.03 now, and deleted `~/.stack`, but the bug persists.

```
$ stack new amy
Writing implicit global project config file to: /home/amy/.stack/global-project/stack.yaml
Note: You can change the snapshot via the resolver field there.
Using latest snapshot resolver: lts-15.8
error: attribute 'ghc883' missing, at (string):1:43
(use '--show-trace' to show detailed location information)
```

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.114, NixOS, 20.03beta1301.708cb6b307b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(amy): `"nixpkgs-18.09.1676.7e88992a8c7"`
 - channels(root): `"nixos-20.03beta1320.9f0f06ac8be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I don't think using a different stackage resolver could help this particular problem. This error occurs when creating a brand new project, before you create the yaml files that would specify which resolver to use. I believe **it's looking for ghc883 to run Stack itself**.

```
$ which stack
/run/current-system/sw/bin/stack
$ stack --version
2.1.3.1 x86_64 hpack-0.33.0
```
