From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: Allow NixOS to use alternate profile paths.
Date: Mon, 12 Mar 2018 01:33:46 +0000
Message-ID: <36840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36840
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it stands, `nix-env --switch profiles` can be used to make Nix use non-standard profile paths. This is useful when multiple nix installations are using the same database. However, NixOS always uses `/nix/var/nix/profiles/system` and can conflict with other NixOS installations using the same database. Another issue is that NixOS forces `/nix/var/nix/profiles/default` into each users path even if root has moved their default profile with `nix-env`.

For starters, I propose adding an option like `system.systemProfile` to the NixOS configuration. By default, it would be set to the current `/nix/var/nix/profiles/system`.

Additional possibilities include adding `/nix/var/nix/profiles/` implicitly and make the value simply `system`. The alternative would be to allow arbitrary profile locations and implicitly set the location as a GC root.

Subsequent changes could pertain to the `default` profile which is used implicitly on NixOS and alternate Nix environments. While its issues could be avoided by switching root's profile, it can still get it the way of a shared database.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36840
