From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: setuid wrappers don't work
Date: Sun, 10 Dec 2017 09:51:25 +0000
Message-ID: <32536.c350536775@nixpkgs.nixlore.dev>
In-Reply-To: <32536@nixpkgs.nixlore.dev>
References: <32536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32536#issuecomment-350536775
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is also reproducible in Steam chrootenv via `steam-run`:
```
$ steam-run ping nixos.org
ping: socket: Operation not permitted
```
And `curl` works!
```
$ ./chrootenv curl http://v.cunat.cz/
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
[...]
```
