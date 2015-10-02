From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf 2.31.7 does not build on Darwin
Date: Fri, 02 Oct 2015 05:18:18 +0000
Message-ID: <10136.c144924601@nixpkgs.nixlore.dev>
In-Reply-To: <10136@nixpkgs.nixlore.dev>
References: <10136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10136#issuecomment-144924601
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting `doCheck = false`, but it's unfortunately not enough - the tests are built during the main build, and not on-demand. I tried the following in my package overrides to prevent tests from being built, which works but is very lame:

```
    gdk_pixbuf = lib.overrideDerivation gdk_pixbuf (o: {
        doCheck = false;
        postConfigure = "echo -e 'all install:\n\ttrue' > tests/Makefile";
    });
```
