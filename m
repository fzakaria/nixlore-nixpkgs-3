From: "andyseve" <andyseve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unexposed taskwarrior theme files
Date: Fri, 17 Apr 2020 14:16:52 +0000
Message-ID: <85444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85444
X-GitHub-Login: andyseve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Unexposed taskwarrior theme files**
Only place where taskwarrior theme files are available is inside nix store path of taskwarrior. This means that .taskrc needs to be changed every time after taskwarrior is built. It would be great if taskwarrior has an option to expose its theme files.

Please do let me know if there is any way of solving this apart from exposing files.

I am currently running a script manually to fix my taskrc. Here is the script:
```
#!/run/current-system/sw/bin/bash
sed -i '$d' ~/.taskrc
tw_path=$(nix-build "<nixpkgs>" -A taskwarrior)
echo "include $tw_path/share/doc/task/rc/solarized-dark-256.theme" >> ~/.taskrc
```
Apologies if the bug report is in wrong format.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85444
