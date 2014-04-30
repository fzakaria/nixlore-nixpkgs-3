From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Wed, 30 Apr 2014 12:02:30 +0000
Message-ID: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UIM is a multilingual input method framework (i.e. programs used to input Japanese, Chinese, Korean, and other complex languages) commonly used in Japan.
This patch adds UIM itself as well as configuration options for input method modules for GTK+ 2, GTK+ 3, and Qt 4. The options tell GTK+ and Qt where shared libraries of input modules are, so that GTK+ and Qt can cooperate with input methods.
Setting `programs.uim.enable = true` in the configuration file installs the UIM and configure GTK+ and Qt. Other input method frameworks such as Fcitx can utilise options `gtk2ImModules`, `gtk3ImModules`, and `qtImModules` to better cooperation with GTK+ and Qt.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2450
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
