From: "willtim" <willtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm appears to have a dependency on accounts service
Date: Tue, 28 Apr 2015 22:51:36 +0000
Message-ID: <7621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7621
X-GitHub-Login: willtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried installing unstable and the lightdm display manager fails to start with: 

"WARNING: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service"

Adding "services.accounts-daemon.enable=true", fixes the issue. Should this be a dependency of lighted?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7621
