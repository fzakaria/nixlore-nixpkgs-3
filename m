From: "MichielDerhaeg" <MichielDerhaeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant service fails when going out of sleep
Date: Sat, 08 Feb 2020 08:15:53 +0000
Message-ID: <79514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79514
X-GitHub-Login: MichielDerhaeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When `networking.wireless.interfaces` is not configured, the script that is called by the wpa_supplicant service iterates over all wireless interfaces and adds them to the wpa_supplicant call.
When the service is restarted by udev however, the interface is not present at this point and wpa_supplicant fails because it gets no arguments.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79514
