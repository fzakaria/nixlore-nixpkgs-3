From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Sane config: Fix config generation to work with the hplip backend in NixOS.
Date: Sun, 23 Aug 2015 12:01:19 +0000
Message-ID: <9404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9404
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ttuegel ,

The generation of the sane-config failed because we attempted to link a second time dll.conf, which I presumed should be the result of the concatenation of the backend.

Also, the generation failed, because the hplip backend does not have a `/etc/sane.d/dll.d` directory, and the find command failed and cause the job to exit.

The second patch removes a `find` command warning about the fact the `-maxdepth` applies globally.

This configuration works well for me, with the `hplip` backend.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9404
base-commit: ef721079ca6911ba5e2fdba83d346f24cb9969e9
