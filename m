From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrapper's handling of @ for response files isn't sound
Date: Sun, 09 Sep 2018 17:32:09 +0000
Message-ID: <46434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46434
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried calling `ld -install_name @rpath/foo/bar` in a macOS build and was surprised to see the cc wrapper treat it as a response file. Can we pick a more unique prefix that is less likely to collide with legitimate usages? How disruptive of a change would that be?

cc @Ericson2314 @orivej who have recently touched that code

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46434
