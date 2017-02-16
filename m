From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jekyll creates read-only files
Date: Thu, 16 Feb 2017 03:43:08 +0000
Message-ID: <22858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22858
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One uses `jekyll new` to create a new tree of files for generating a web site. So the intent is to edit those files. But the files produced are read-only, so user must do a `chmod` before each new file can be edited.

I haven't looked at the source yet, but I imagine this is because jekyll copies the site template out of an installed gem or something, and all the files there are 444 (read-only) because it's in the Nix store.

### Steps to reproduce

```
% nix-shell -p jekyll --command "jekyll new myweb"
% ls -l myweb
total 36
-r--r--r-- 1 league users  536 Feb 15 22:34 about.md
-r--r--r-- 1 league users  891 Feb 15 22:34 _config.yml
drwxr-xr-x 2 league users 4096 Feb 15 22:34 css
-r--r--r-- 1 league users 1291 Feb 15 22:34 feed.xml
drwxr-xr-x 2 league users 4096 Feb 15 22:34 _includes
-r--r--r-- 1 league users  506 Feb 15 22:34 index.html
drwxr-xr-x 2 league users 4096 Feb 15 22:34 _layouts
drwxr-xr-x 2 league users 4096 Feb 15 22:34 _posts
drwxr-xr-x 2 league users 4096 Feb 15 22:34 _sass
% ls -l myweb/_layouts
total 12
-r--r--r-- 1 league users 248 Feb 15 22:34 default.html
-r--r--r-- 1 league users 209 Feb 15 22:34 page.html
-r--r--r-- 1 league users 618 Feb 15 22:34 post.html
```

## Technical details

* System: NixOS 16.09.1600.140ff04 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 16.09.1698.2da8a5d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22858
