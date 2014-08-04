From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice has broken desktop files: "Exec=..." contains bad filepath
Date: Mon, 04 Aug 2014 19:06:30 +0000
Message-ID: <3463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3463
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Exec=` line in libreoffice desktop files (wrongly) have a trailing version number:

```
$ grep Exec= result/share/applications/writer.desktop 
Exec=/nix/store/77vvk2frpqlj9022l4911w871gqb2fx8-libreoffice-4.2.5.2/bin/soffice4.2 --writer %U
```

But there is no `.../soffice4.2` binary, only `.../soffice`. Upstream bug?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3463
