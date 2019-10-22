From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: add devdoc
Date: Tue, 22 Oct 2019 09:30:17 +0000
Message-ID: <71648.c544879536@nixpkgs.nixlore.dev>
In-Reply-To: <71648@nixpkgs.nixlore.dev>
References: <71648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71648#issuecomment-544879536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs build but some referenced files (indexes) just seem to be missing:

```
Error opening file /nix/store/csysayjxzc44y8c25y2aar63jgwn2r98-gtk+3-3.24.11-devdoc/share/gtk-doc/html/gtk3/api-index-deprecated.html: No such file or directory
```

And when I try to view a file that is there, I just get nothing, similarly to some other packages. Perhaps Devhelp is broken.

I am using `env XDG_DATA_DIRS=(nix-build -A gtk3.devdoc --no-link)/share devhelp`
