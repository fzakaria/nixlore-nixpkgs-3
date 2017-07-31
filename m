From: "swistak35" <swistak35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Elasticsearch 5.x not starting inside nixos-container
Date: Mon, 31 Jul 2017 06:30:25 +0000
Message-ID: <27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27788
X-GitHub-Login: swistak35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to run elasticsearch 5.x inside nixos-container, this command: https://github.com/NixOS/nixpkgs/blob/76430ecd9f36bcfd1682d34c47f69a8e7708df6b/nixos/modules/services/search/elasticsearch.nix#L180 will fail because of running inside container, not host. 

### Steps to reproduce

Setup declarative nixos container and try to add elasticsearch service with package version 5.x, service won't start, because the pasted above command will fail with error `sysctl: setting key "vm.max_map_count": Read-only file system`.

Disclaimer: I'm neither on unstable branch, nor 17.03 - I have copied elasticsearch nix declarations from the repo and I'm running it on my 16.03 machine. I believe another simplest way to reproduce it would be to setup host with the container and after running `machinectl shell my-container` trying to run `sysctl -w vm.max_map_count=262144` - it gives me the same error.

### Workaround

I'm currently workarounding it successfully with configuration on the host:

```
  boot.kernel.sysctl =
    {
      "vm.max_map_count" = 262144;
    };
```

And this is not-ugly enough to be satisfying for me :)

### Fix

I'm no pro in NixOS, but I could consider fixing it (or at least writing failing test) if someone could point me to the similar issue in the past.

## Technical details

* System: `16.03.git.2ed3eee`
* Nix version: `nix-env (Nix) 1.11.2`
* Nixpkgs version: `16.03.1349.dda40aa8d1` (custom repo)
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27788
