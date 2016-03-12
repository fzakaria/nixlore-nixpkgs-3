From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Apache HTTP/2
Date: Sat, 12 Mar 2016 10:49:06 +0000
Message-ID: <13857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13857
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`). https://zimbatm.com now supports http/2
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

In NixOS you can enable HTTP/2 like this:

```
services.httpd.extraModules = [ "http2" ];
services.httpd.extraConfig = ''
  Protocols h2 http/1.1
'';
```

And configure SSL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13857
base-commit: ab2b2670c8b9addd675d77941db60ae45f9c672f
