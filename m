From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dockerTool.buildImage`: parent image symlinked directory could be ignored
Date: Fri, 08 Mar 2019 13:31:51 +0000
Message-ID: <57073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57073
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a parent image contains a symlinked directory such as `/bin -> /usr/bin` and if  the child image `contents` contains a file in `/bin`, the parent symlink will be ignored and replaced by the new `/bin` directory at runtime.

The `docker` behavior would be to write the content to `/usr/bin` instead of `/bin`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57073
