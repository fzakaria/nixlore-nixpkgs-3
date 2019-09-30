From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: init at 4.21.3
Date: Mon, 30 Sep 2019 21:54:24 +0000
Message-ID: <66089.r295273274@nixpkgs.nixlore.dev>
In-Reply-To: <66089@nixpkgs.nixlore.dev>
References: <66089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66089#pullrequestreview-295273274
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash the commits into two commits, one which adds you, and then 1 for the package

```
maintainers: add servalcatty
v2ray: init at 4.20.0
```
if you want the lazy way to do this:
```
git reset HEAD~6 #dump everything into unstaged
git add  maintainers/maintainer-list.nix
git commit -m "maintainers: add servalcatty"
git add pkgs/
git commit -m "v2ray: init at 4.20.0"
git push servalcatty v2ray --force
```
