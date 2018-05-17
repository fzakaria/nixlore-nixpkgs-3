From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat clashes with travis
Date: Thu, 17 May 2018 16:38:57 +0000
Message-ID: <40674.c389931051@nixpkgs.nixlore.dev>
In-Reply-To: <40674@nixpkgs.nixlore.dev>
References: <40674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40674#issuecomment-389931051
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting something a bit different:
```
[@x1:~]$ nix-env -iA nixos.travis nixos.lolcat
installing 'travis-1.8.8'
installing 'lolcat-99.9.11'
building '/nix/store/9nbh2gly97brcd4kgrh916s7hs4qacz8-user-environment.drv'...
error: packages '/nix/store/h1lpzdg5gljg8gppr2l4h38k0iqlq5na-lolcat-99.9.11/lib/ruby/gems/2.4.0/cache/bundler-1.14.6.gem' and '/nix/store/dkd4jbyvp88lppggpawlabym976bivws-travis-1.8.8/lib/ruby/gems/2.4.0/cache/bundler-1.14.6.gem' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/9nbh2gly97brcd4kgrh916s7hs4qacz8-user-environment.drv' failed with exit code 1
error: build of '/nix/store/9nbh2gly97brcd4kgrh916s7hs4qacz8-user-environment.drv' failed
```

There is a conflict but if I look at those files they both resolve to the same symlink:
```
[@x1:~]$ readlink /nix/store/h1lpzdg5gljg8gppr2l4h38k0iqlq5na-lolcat-99.9.11/lib/ruby/gems/2.4.0/cache/bundler-1.14.6.gem
/nix/store/c0yrkixjw8bxm6l9jx3i62f2x281xipm-bundler-1.14.6/lib/ruby/gems/2.4.0/cache/bundler-1.14.6.gem

[@x1:~]$ readlink /nix/store/dkd4jbyvp88lppggpawlabym976bivws-travis-1.8.8/lib/ruby/gems/2.4.0/cache/bundler-1.14.6.gem
/nix/store/c0yrkixjw8bxm6l9jx3i62f2x281xipm-bundler-1.14.6/lib/ruby/gems/2.4.0/cache/bundler-1.14.6.gem
```
