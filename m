From: "lucasimi" <lucasimi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox fails to start since update 62.4.103
Date: Mon, 03 Dec 2018 19:30:24 +0000
Message-ID: <51468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51468
X-GitHub-Login: lucasimi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropbox fails to start on NixOS after update 63.4.103. After running `dropbox start` I got an error message suggesting a permission problem. However checking the error log the line which seemed to be relevant was the following one: `ImportError: libglapi.so.0: cannot open shared object file: No such file or directory`.

I fixed this problem by setting the correct LD_LIBRARY_PATH variable pointing to one of my system's `libglapi.so.0` inside `~/.dropbox-dist/dropbox-lnx.x86_64-62.4.103/dropboxd/`. By running again `dropbox start` I got a similar error complaining about a missing `libxshmfence.so.1`. Using the same trick I managed to solve the issue and now Dropbox starts correctly (I don't know is this is the right way to fix it, but I suspect that upcoming releases will overwrite dropboxd).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51468
