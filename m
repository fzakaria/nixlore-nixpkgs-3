From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Wed, 09 Oct 2019 06:59:52 +0000
Message-ID: <70216.c539866480@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-539866480
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't building, because apparently the hash is wrong:
```
trying https://gitlab.com/api/v4/projects/gitlab-org%2Fgitlab-workhorse/repository/archive.tar.gz?sha=v8.10.0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  196k  100  196k    0     0   912k      0 --:--:-- --:--:-- --:--:--  912k
unpacking source archive /private/tmp/nix-build-source.drv-0/archive.tar.gz?sha=v8.10.0
hash mismatch in fixed-output derivation '/nix/store/yr8w0isia86rg96wl4f2ikbg4h8ahw2h-source':
  wanted: sha256:11cfhh48dga5ghfcijb68gbx0nfr5bs3vvp2j1gam9ac37fpvk0x
  got:    sha256:07hv2kl2w1gw9613mvz844vy2dc4my4d8n9b36j25hyaw564zj82
```
(from hydra: https://hydra.nixos.org/build/102785558/nixlog/18 )

Could you have a look at that?
