From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux headers with hard-coded version
Date: Mon, 05 Mar 2018 01:44:09 +0000
Message-ID: <36319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36319
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the following in `all-packages.nix`:

```
  inherit (callPackages ../os-specific/linux/kernel-headers { })
    linuxHeaders;
```

In there, we find that we have a hard-coded version of the kernel headers (currently 4.15).
Why would the kernel headers not be exposed through the used kernel?
Do people with a 4.9 kernel really want 4.15 kernel headers when developing?
What am I missing? :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36319
