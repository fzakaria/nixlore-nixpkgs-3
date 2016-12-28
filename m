From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd user-units can't be easily enabled/disabled per user
Date: Wed, 28 Dec 2016 12:28:31 +0000
Message-ID: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit files emitted by `systemd.user.services.*` don't have an `[Install]` section, so users can't* enable/disable it with `systemctl --user (enable|disable)` (they can still create the ~/.config/systemd/user/default.target.wants/ symlinks by hand if needed).

It might seem that you could fix this in `configuration.nix` with something like:

      systemd.user.services.syncthing.wantedBy = [ "default.target" ];

But that turns it on for *all* users, including root(!) and sddm(!!).

I know NixOS doesn't use `[Install]` in general, but for user-units, which are meant to be used and, to some extent, configured by individual, nonprivileged users, it makes sense to permit it; furthermore -- although I'm not sure what a good way to accomplish this -- it would be nice if the system administrator had some way of saying "auto-enable this user-unit only for the following users".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21460
