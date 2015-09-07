From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `desktopManagerHandlesLidAndPower` should be set per session not global
Date: Mon, 07 Sep 2015 21:32:47 +0000
Message-ID: <9706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9706
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The state of `services.xserver.displayManager.desktopManagerHandlesLidAndPower` be set per session and not globally as my "none + xmonad" session wants to be true and my kde5 session wants it to be false.

While @Profpatsch 's commit 44c12dc0ff131653f35fc63e97257bf089082c21 moves the act setting downstream, this now creates a problem if the variable is set to different values as it is still of global scope. In the above example I needed to disable it globally to remove the conflict (or rather, I let kde5.enable set it globally for me).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9706
