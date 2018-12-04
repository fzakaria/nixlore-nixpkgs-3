From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 04 Dec 2018 15:49:04 +0000
Message-ID: <51444.c444148500@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444#issuecomment-444148500
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some test failures:

- [x] [`python3.pkgs.pyjwt`](https://hydra.nixos.org/build/85423136).  Reverting bcf736b325cbc577ed083995366396656e93e96c fixed the issue.  28cdb6e841b9098517c2a7957454437387ca887d fixes the build with pytest-3.9.0 so we shouldn't need to use pytest_37 

- [ ] [`libcouchbase`](https://hydra.nixos.org/build/85451720) fails a test, reproducable locally. Touched by openssl upgrade: ae29a9e688845f276c60aa48e3d8426a2b9b2d6d
