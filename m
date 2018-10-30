From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make "libc" overridable (like a normal library)
Date: Tue, 30 Oct 2018 19:04:51 +0000
Message-ID: <49481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49481
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of my roadmap for cross compilation. I've talked with @ericson2314 about this, and I think it solves some of the issues we have had with Musl. Here are the things to be done:

- [ ] Implement "crossOverlays" that use the cross stdenv without actually using a cross compiler (#48803). Packages overriden in crossOverlays take effect in the /target packages/ only.
- [ ] Add a "libc" attr that goes to the libc being used. (glibc on Linux, libSystem on macOS)
- [ ] Have pkgsMusl just use crossOverlays. This will hopefully avoid some of the awkwardness around https://github.com/NixOS/nixpkgs/commit/01dfe3f56019b0c330bc2e46da90146698844330. The implementation should be pretty straightforward. Just something like this:

```nix
{
  pkgsMusl = nixpkgsFun {
    inherit overlays config;
    crossOverlays = [
      (self: super: { libc = super.musl; })
    ];
  };
}
```

/cc @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49481
