From: "akirakyle" <akirakyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion: add an aarch64 channel
Date: Sat, 21 Mar 2020 04:32:55 +0000
Message-ID: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049
X-GitHub-Login: akirakyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running nixos on a Pinebook Pro which uses an aarch64 board. I'm on the nixos-19.09 channel and I recently upgraded and much to my surprise nix started trying to build firefox which after an hour or so ran out of memory. I was under the impression that such a build would be cached from hydra given my experience with nix on x86_64 machines. However it seems that the nixos-19.09 channel doesn't actually critically depend on any aarch64 builds besides the minimal iso and sd card images. 

This means that I have to find the last building firefox on hydra and pin nixpkgs at that version. The same can apply to other packages for example the ghc which I also have to pin at a different prior nixpkgs version.

It may smooth out the user experience on aarch64 to have a channel which critically depends on a similar set of aarch64 packages as x86_64 packages in the nixos-19.09 channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83049
