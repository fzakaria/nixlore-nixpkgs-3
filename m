From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex2html: init at 1.98
Date: Tue, 18 Oct 2016 21:55:14 +0000
Message-ID: <19627.c254651079@nixpkgs.nixlore.dev>
In-Reply-To: <19627@nixpkgs.nixlore.dev>
References: <19627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19627#issuecomment-254651079
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What directory cannot be created? I cannot reproduce the issue that you describe.

For example:

``` bash
pkgname="ocamlPackages.calendar"
mkdir -p ~/tmp/"$pkgname"
nix-shell ~/nixpkgs -A "$pkgname" --command "export out=~/tmp/$pkgname; cd ~/tmp/$pkgname; return"
```

tells me

```
mkdir: cannot create directory ‘/nix/store/di78cbxiisf91qqhsns4727h9wqyzgc7-ocaml-calendar-2.5’: Read-only file system
```

I had a similar error when I tried building `bibtex2html` as an OCaml package.

The following works fine though:

``` bash
nix-env -f ~/nixpkgs -iA ocamlPackages.calendar
```
