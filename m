From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird DNS resolutions with NixOS + NetworkManager
Date: Tue, 13 Nov 2018 00:11:02 +0000
Message-ID: <50290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50290
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi. This isn't my best bug report, but I'm at my wit's end and am hoping for some debugging suggestions.

I regularly find myself in situations where DNS resolution is not working in my browser despite it working just fine with `dig` in my terminal.

The screenshot here shows this: 
![whatthefuck](https://user-images.githubusercontent.com/327028/48382271-2a5c2e80-e695-11e8-8151-84a9d944808b.png)

This will persist for some number of minutes and then all of the sudden it will start working.

I don't think it's browsers caching negative hits either, because I waited until the network was up and DNS was working before I opened Chrome and tried there.


### Steps to reproduce

Use `NetworkManager` with NixOS, Leaving other networking options alone. Leave the DNS servers in NM to be the default pushed over DHCP.

Nothing special going on locally as far as DNS resolution is concerned.

I've never experienced this issue on a non-NixOS distribution before when using NM, etc.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.1, NixOS, 19.03.git.79ac9c3f8da (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50290
