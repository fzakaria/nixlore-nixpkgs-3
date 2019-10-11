From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFE(nixos): Add generic target for internet accessibility
Date: Fri, 11 Oct 2019 08:21:39 +0000
Message-ID: <70960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70960
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a laptop, which connects to WiFi-router. The connection takes some time (up to 30s). I also have a service which depends on internet access (backup). On laptop lid-close/open, when backup timer fires during latop sleep, I have backup process started, but it fails immediately because internet is not yet accessible.

Would be great to have a systemd target (like `network-online.target`) that can be used in `wants = [ "internet-accessible.target" ];`, to simplify service definition. This target is non-trivial to implement correctly.

Or, if this is too specialized, what is a better solution? Keep restarting backup process until succeeded?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70960
