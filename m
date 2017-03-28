From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build OpenJDK from source on Darwin
Date: Tue, 28 Mar 2017 12:55:48 +0000
Message-ID: <24406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24406
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently both OpenJDK 7 and 8 are just prebuilt binaries on Darwin, which leads to weird discrepancies from their counterparts on Linux. One example is that since we're using the Azul (Zulu) OpenJDK 8, we get crypto key length restrictions by default. I fixed that particular issue, but branched expressions between platforms always create maintenance pain and it'd be nice to share the code.

The main obstacle is that the OpenJDK 8 build (I don't really care about 7) assumes a bunch of annoying xcodey stuff (which I think is also horribly outdated by xcode standards) on Darwin, which we'll either need to patch out or satisfy with something like `xcbuild`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24406
