From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could an interrupted nixos-rebuild fail to release locks, preventing future rebuilds?
Date: Sun, 16 Jun 2019 05:01:11 +0000
Message-ID: <63183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63183
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I ran `nixos-rebuild switch --upgrade` and it seemingly hung for hours at "created 16760 symlinks in user environment", late in the rebuild process, until I interrupted it with Control-C. I then tried to run it again, and it hung much earlier in the process, with the message "waiting for locks or build slots...", just after printing a list of the derivations that would be built. I interrupted and re-ran it again, and I get the same result: seemingly hanging at "waiting for locks or build slots...".

Is it plausible that my interrupting the first invocation of `nixos-rebuild` caused it to exit without releasing necessary locks, thereby preventing future rebuilds from succeeding? If so, how could I fix the locks in question so that I can rebuild?

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.33-hardened, NixOS, 19.09pre182256.168d1031af4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre182743.7815c86c104"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63183
