From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant: service won't start if config file is a link to the store
Date: Mon, 31 Aug 2015 16:39:12 +0000
Message-ID: <9578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9578
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `preStart` script for `wpa_supplicant` tries to set permissions and possibly append text to `/etc/wpa_supplicant.conf`. If these operations fail, the daemon won't start. This is annoying for users who have their own system modules which generate a `wpa_supplicant` configuration as a read-only file in the store.

See also #9466, cc @thoughtpolice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9578
