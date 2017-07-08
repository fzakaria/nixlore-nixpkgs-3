From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phantomjs2 does not build on darwin
Date: Sat, 08 Jul 2017 05:50:38 +0000
Message-ID: <22172.c313836147@nixpkgs.nixlore.dev>
In-Reply-To: <22172@nixpkgs.nixlore.dev>
References: <22172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22172#issuecomment-313836147
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing this issue, this time due to `openssl` it seems.

Steps to reproduce: `nix-shell -p phantomjs2`
```
/private/var/folders/x4/92d7c1vd7wl88gdw6668rnr80000gp/T/nix-build-phantomjs-2.1.1.drv-0/phantomjs/src/qt /private/var/folders/x4/92d7c1vd7wl88gdw6668rnr80000gp/T/nix-build-phantomjs-2.1.1.drv-0/phantomjs
/private/var/folders/x4/92d7c1vd7wl88gdw6668rnr80000gp/T/nix-build-phantomjs-2.1.1.drv-0/phantomjs
configuring
no configure script, doing nothing
building

ERROR: Failed to build PhantomJS! Could not find OpenSSL
configuring Qt Base, please wait...
builder for ‘/nix/store/hhhcfakn9knzr8xwzbc5548dwx010cjj-phantomjs-2.1.1.drv’ failed with exit code 1
```
