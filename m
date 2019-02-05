From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix search runs out of memory on VirtualBox ova
Date: Tue, 05 Feb 2019 17:06:54 +0000
Message-ID: <55278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55278
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For a good user experience, these basic Nix command should work out of the box. Here is what happens with the OVA VirtualBox image:

```
$ nix search
GC Warning: Out of memory - trying to allocate requested amount (336 bytes)...
GC Warning: Out of memory - trying to allocate requested amount (336 bytes)...
GC Warning: Out of memory - trying to allocate requested amount (336 bytes)...
GC Warning: Out of memory - trying to allocate requested amount (336 bytes)...
GC Warning: Out of memory - trying to allocate requested amount (336 bytes)...
GC Warning: Header allocation failed: dropping block
GC Warning: Failed to expand heap by 16777216 bytes
GC Warning: Failed to expand heap by 262144 bytes
GC Warning: Out of Memory! Heap size: 630 MiB. Returning NULL!
error: executing 'less -R': Cannot allocate memory
```

You can always just increase the memory, but this seems a little bit inconvenient. Perhaps we should ship with a .json file included with the channel?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55278
