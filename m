From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild still doesn't degrade well
Date: Sat, 19 Jan 2019 04:52:25 +0000
Message-ID: <54302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54302
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have 6 cachix servers enabled. Cachix is down. `nixos-rebuild switch` is trying every server, on every package, and the timeout is simply too high. I can't imagine how many days it would take to finish the update to complete at this rate.

`nixos-rebuild switch --option substituters https://cache.nixos.org` works around the issue, but this isn't necessarily a great UX to have to resort to.

It seems that some component could detect that a mirror is down on the first package, and then disregard it on subsequent requests. If it makes sense, it could even handle 404s differently than 500s or `connection refused`, etc, retrying servers on subsequent packages from a potentially transient 404, etc.

### Steps to reproduce

Use cachix, try to upgrade your system right now.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.2, NixOS, 19.03.git.be445a9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/home/cole/code/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54302
