From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: enable SND_OSSEMUL
Date: Tue, 19 Feb 2019 10:48:37 +0000
Message-ID: <56043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56043
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #54074

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested simply using:
```nix
import ./make-test.nix ({ pkgs, ...} :
{
  name = "alsa-oss";
  nodes.server.sound.enable = true;
  testScript = ''
    $server->waitForUnit("multi-user.target");
    $server->fail("journalctl -b | grep \"Failed to find module 'snd_pcm_oss'\"");
  '';
})
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56043
base-commit: e4035c3e0e6aa6b7b9fe2001406d78a0a0af4f8c
