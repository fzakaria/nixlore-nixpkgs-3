From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Sun, 08 Jan 2017 14:48:56 +0000
Message-ID: <15339.c271155569@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-271155569
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about not stripping everything by default, and instead calculating dependencies on stripped binaries but keeping the originals?
>
> So build time dependencies will not be part of the dependency graph that way, hopefully.

@wmertens Not a bad idea, but this is a drastic change in the assumptions on the nix store. Dependencies are defined as the references to the nix-store contained in the package. Changing that is way beyond the scope of this PR.

> I'm sorry, I've been swamped by other nixpkgs issues, neglecting especially more work-intensive tickets like this one.

@vcunat This PR is cpu-intensive, not really work-intensive :-). Would you mind staging it again ? or dedicating a separate hydra branch to this one. I have tested as much as I could with my limited tools. I am still trying to install hydra on my server. Its tougher than one would expect :-).

The issue is still present. On my current system, I get
```
$ blame () {comm -12 <(nix-store -qR /run/current-system | sort) <(nix-store -q --referrers "$1" | sort); }
$ blame /nix/store/njdkyj7lk0ghyaiyd73xm045vzddv1db-gcc-5.4.0
/nix/store/j5plvf0jn9ywd7amwb4f2zsddkqdq8j3-php-7.0.14          
/nix/store/k2087nwdxr4v9ychx8cick7g2cis801a-apr-1.5.2-dev
/nix/store/n5s3zqfnf10xg227yam0zmqwpjbg1xy5-libtool-2.4.
/nix/store/qbca0n2m92c5lx8iisgkjaxgwzyrdbix-apache-httpd-2.4.23
/nix/store/yrxm2jz2ki37f2zl80ln4higlygk1l5i-hydra-2016-04-15
/nix/store/njdkyj7lk0ghyaiyd73xm045vzddv1db-gcc-5.4.0
/nix/store/w303yxk4fs7adw6mq8jn5hj8bh0r47i3-gcc-wrapper-5.4.0
$ blame /nix/store/w303yxk4fs7adw6mq8jn5hj8bh0r47i3-gcc-wrapper-5.4.0
/nix/store/bzlniad3yydk7w7b51hk7qddy31sdyf2-rpm-4.13.0-rc1
/nix/store/k2087nwdxr4v9ychx8cick7g2cis801a-apr-1.5.2-dev
/nix/store/n5s3zqfnf10xg227yam0zmqwpjbg1xy5-libtool-2.4.6
/nix/store/vn240njwiw71sr7v2j5i2d5wsv3xb6ji-mariadb-client-10.1.19-bin
/nix/store/w303yxk4fs7adw6mq8jn5hj8bh0r47i3-gcc-wrapper-5.4.0
```
At least mariadb, php and apache should *not* depend on the gcc command/wrapper.
