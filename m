From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MariaDB/MySQL `mysqldumpslow` command needs shebang fixes
Date: Thu, 07 Mar 2019 16:06:24 +0000
Message-ID: <57030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57030
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
bsmith0pts/2bsmith-y900~ mysqldumpslow
zsh: /run/current-system/sw/bin/mysqldumpslow: bad interpreter: /var/empty/bin/perl: no such file or directory
bsmith0pts/2bsmith-y900~ ls -l /run/current-system/sw/bin/mysqldumpslow
26769263 4 lrwxrwxrwx 1 root root 77 Dec 31  1969 /run/current-system/sw/bin/mysqldumpslow -> /nix/store/k8rcqcrky18iba8z9zbp25ijn0jmwnxm-mariadb-10.2.17/bin/mysqldumpslow*
bsmith0pts/2bsmith-y900~ head -1 /run/current-system/sw/bin/mysqldumpslow
#!/var/empty/bin/perl
```


### Steps to reproduce

Install the MySQL or MariaDB packages and try and use this tool.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57030
