From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailutils broken again
Date: Sun, 18 Jun 2017 00:33:50 +0000
Message-ID: <26682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26682
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
make  install-exec-hook
make[3]: Entering directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
for i in maidag; do\
	chown root:mail /nix/store/rkzp3nic1jqhnd9xrxm8ckppccv8869h-mailutils-2.2/sbin/$i;\
	chmod 4755 /nix/store/rkzp3nic1jqhnd9xrxm8ckppccv8869h-mailutils-2.2/sbin/$i;\
done
chown: invalid group: 'root:mail'
chmod: changing permissions of '/nix/store/rkzp3nic1jqhnd9xrxm8ckppccv8869h-mailutils-2.2/sbin/maidag': Operation not permitted
make[3]: *** [Makefile:1284: install-exec-hook] Error 1
make[3]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
make[2]: *** [Makefile:1224: install-exec-am] Error 2
make[2]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
make[1]: *** [Makefile:1174: install-am] Error 2
make[1]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
make: *** [Makefile:1036: install-recursive] Error 1
builder for ‘/nix/store/z9xh02asacmsmw69ywn7lg0f1q2gxg3r-mailutils-2.2.drv’ failed with exit code 2
error: build of ‘/nix/store/z9xh02asacmsmw69ywn7lg0f1q2gxg3r-mailutils-2.2.drv’ failed
```

Full output: https://davidak.basecom.de/paste/?707fe2c1bcc347fa#hs3hh2pDpemJb8Nf5WOmneMd6ISFN78g+756CCTRjy4=

cc @vrthra 

### Steps to reproduce

```
nix-env -i mailutils
```

## Technical details

* System: NixOS 17.03.1316.412b0a17aa (Gorilla)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: "17.03.1316.412b0a17aa"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26682
