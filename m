From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium fontconfig tries to read /etc/fonts/fonts.conf and fails
Date: Wed, 19 Nov 2014 14:53:11 +0000
Message-ID: <5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5050
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chromium-38 from today's master built on nixos 14.04 has a broken font setup. It tries to read /etc/fonts/fonts.conf  but cannot handle xml:space attributes. This results in chromium only having a monospaced luxi font available. The same error occurs with musescore.
An ugly fix is to remove xml:space attributes from /etc/fonts/fonts.conf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5050
