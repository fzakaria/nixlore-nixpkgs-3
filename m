From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos: labels part 2
Date: Sat, 10 Feb 2018 01:35:56 +0000
Message-ID: <34795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34795
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Continuation of  #10996 on steroids and some OCD-related changes.
Now you can do, e.g.
```nix
{
  system.nixos.tags = [ "with-xen" ];
  virtualisation.xen.enable = true;
}
```
and it will influence the label. This is useful for farming clusters of computers with different configurations as `for a in <machine-list>; do echo -n "$a "; ssh $a -- "basename $(readlink -f /run/current-system) | cut -d- -f2-"; done` then can show everything you want to know.

681fe402c0b6570d6ae767853bd56e195b1f49c9 introduces what 2a05368ff3217175cd87105e778e2e70bc7eef1c removed because that feature is useful no matter how much of 47950b53538471c1aff04b00790fadded7eca207 and 0b9d9eded15e13079b1f0fef059ecb25bfb308c4 you add.

###### Things done

- [X] Running on it for years.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34795
base-commit: 57062da954e96b713e5c1b889651baef195d828a
