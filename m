From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of the BEAM package set
Date: Sun, 06 Oct 2019 12:17:49 +0000
Message-ID: <70524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70524
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now the BEAM package set snapshot is left without maintenance and update since 2018. The BEAM community have move to lock files handled by its build tool (mainly mix and rebar3). With the deployment of sandboxing, the hermetic build of rebar3 patched for Nix has been abandoned and deleted in #54115 .

Following #54115 and #53834 and also https://discourse.nixos.org/t/state-of-the-beam-ecosystem-in-nix/4202/, it seems obvious that the BEAM community do not expect this to continue. There have been multiple tentative and work in progress to build a tool to incorporate these build tools lockfile into nix. And flakes may help on the long run.

While the community is coalescing around a long run solution, I would like to get rid of the package set and the associated functions, and update the documentation to explicitly state that you need to download dependencies by hand without sandboxing. This is already what everyone is doing due to the age of the snapshot of hex. Better get rid of the maintenance burden.

I am interested in hearing reasons to not do so and help around how to word this and alert users of possible break in their build. I doubt it will affect too many people.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70524
