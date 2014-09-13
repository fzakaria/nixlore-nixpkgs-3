From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Pulseaudio support for 32bit alsa app playback on 64bit linux.
Date: Sat, 13 Sep 2014 04:14:15 +0000
Message-ID: <4057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4057
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Background: http://thread.gmane.org/gmane.linux.distributions.nixos/3435

On x86_64, alsaLib loads a 64bit lib from /etc/asound.conf for playback via pulseaudio, then 32bit apps (such as wine) fail to load the lib. Alsa doesn't include a way to try multiple libraries, so there is no way to specify 32bit/64bit libs at the same time. This patch adds a 'libs' array entry to asound config files so that any number of libraries can be specified in asound config files. Alsa will try to open all of them, allowing libraries for multiple archs to be specified.

Fixes wine audio playback via pulseaudio on "x86_64-linux".
- Possible Mass Rebuild - Rebuilds anything that depends on alsaLibs (-> pulseaudio), about 1.5k packages including most large applications.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4057
base-commit: be2fe360dbcaea6e942362b49b26fcc25b33ceb9
