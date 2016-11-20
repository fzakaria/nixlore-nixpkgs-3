From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb uses incorrect relative path in mysql_install_db
Date: Sun, 20 Nov 2016 20:16:13 +0000
Message-ID: <20585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20585
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mysql_install_db` script provided by mariadb incorrectly falls back to 
```
print_defaults="./bin/my_print_defaults"
```
which prevents finding the `my_print_defaults` script. It should use an absolute path instead.

Attn: @thoughtpolice @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20585
