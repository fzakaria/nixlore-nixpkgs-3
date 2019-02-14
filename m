From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: choose correct executable when restarting
Date: Thu, 14 Feb 2019 16:58:30 +0000
Message-ID: <55739.c463705230@nixpkgs.nixlore.dev>
In-Reply-To: <55739@nixpkgs.nixlore.dev>
References: <55739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55739#issuecomment-463705230
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda is it really necessary to patch the sources? As far as I know the problem is in `sys.argv[0]` that was changed by nix for any python applications. `sys.argv[0]` has `..qutebrowser-wrapped-wrapped` path instead of just `qutebrowser`. I think it could be simply fixed by
```
postFixup = ''
  sed -i 's/\.qutebrowser-wrapped/qutebrowser/' $out/bin/..qutebrowser-wrapped-wrapped
'';
```
