From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What's the logic for the `nixFallback` behavior in `nixos-rebuild.sh`?
Date: Wed, 01 Mar 2017 20:50:53 +0000
Message-ID: <23349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23349
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had some really awkward behavior on a system where (for reasons I haven't yet figured out), a NixOS EC2 image booted up, reconfigured itself from userdata, and for whatever reason decided to do so using `nixUnstable`, which in my bad luck, happened to be 1.12, when regular `nix` was still on 1.11.6 (before 1.11.7 was made compatible with the new 1.12 schema). This resulted in a machine that was configured properly but had a store on a schema version that Nix no longer worked with.

That got me looking at how `nixUnstable` got into the picture and I found the fallback logic in `nixos-rebuild`. There seems to be no documentation around it or why it exists. Is it still needed? It seems awkward... it won't always cause issues like mine, but in the name of simplifying things, is it really necessary?

@edolstra @shlevy and anyone else who might have been around back in the good ol' days when it was introduced.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23349
