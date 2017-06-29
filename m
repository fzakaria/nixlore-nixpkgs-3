From: "GuillaumeSeren" <GuillaumeSeren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils broken again
Date: Thu, 29 Jun 2017 14:52:21 +0000
Message-ID: <26682.c311991322@nixpkgs.nixlore.dev>
In-Reply-To: <26682@nixpkgs.nixlore.dev>
References: <26682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26682#issuecomment-311991322
X-GitHub-Login: GuillaumeSeren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
I think the problem is happening again (been fixed for a few days) on master
```
make  install-exec-hook           
make[3]: Entering directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
for i in maidag; do\
        chown root:mail /nix/store/6xa1gw1n4vcy65kpjkgmhblmm8m83x8n-mailutils-2.2/sbin/$i;\
        chmod 4755 /nix/store/6xa1gw1n4vcy65kpjkgmhblmm8m83x8n-mailutils-2.2/sbin/$i;\
done          
chown: invalid user: 'root:mail' 
chmod: changing permissions of '/nix/store/6xa1gw1n4vcy65kpjkgmhblmm8m83x8n-mailutils-2.2/sbin/maidag': Operation not permitted
make[3]: *** [Makefile:1284: install-exec-hook] Error 1
make[3]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
make[2]: *** [Makefile:1224: install-exec-am] Error 2
make[2]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
make[1]: *** [Makefile:1174: install-am] Error 2
make[1]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/maidag'
make: *** [Makefile:1036: install-recursive] Error 1
builder for ‘/nix/store/ldmn81ycqgzhg8cpzh2fzy4i30wk2d3f-mailutils-2.2.drv’ failed with exit code 2
```
