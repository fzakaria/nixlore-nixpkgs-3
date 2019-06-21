From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildbot: hash mismatch
Date: Fri, 21 Jun 2019 14:16:02 +0000
Message-ID: <63611.c504442085@nixpkgs.nixlore.dev>
In-Reply-To: <63611@nixpkgs.nixlore.dev>
References: <63611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63611#issuecomment-504442085
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce locally:
```
# nix-build . -A python3Packages.buildbot-plugins.wsgi-dashboards.src
these derivations will be built:
  /nix/store/mxcl16dyy1z39sxgr03kifrdaar3p9c1-buildbot-wsgi-dashboards-2.3.1.tar.gz.drv
building '/nix/store/mxcl16dyy1z39sxgr03kifrdaar3p9c1-buildbot-wsgi-dashboards-2.3.1.tar.gz.drv'...

trying https://files.pythonhosted.org/packages/source/b/buildbot-wsgi-dashboards/buildbot-wsgi-dashboards-2.3.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  577k  100  577k    0     0  2662k      0 --:--:-- --:--:-- --:--:-- 6100k
hash mismatch in fixed-output derivation '/nix/store/053sp3s749ldnl37g9xgyw5v3hp94vkc-buildbot-wsgi-dashboards-2.3.1.tar.gz':
  wanted: sha256:13lr7lzi9sv0s6xrfalq0dkcys6fp7hn0787rjhnz9gc7x83aqjv
  got:    sha256:1jhvq61x0bzh03nd2ac11swdjn0ndnx3ac7x9v3m3v0pgr08rc28
error: build of '/nix/store/mxcl16dyy1z39sxgr03kifrdaar3p9c1-buildbot-wsgi-dashboards-2.3.1.tar.gz.drv' failed
```

cc @lopsided98 @nand0p @ryansydnor
