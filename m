From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Fri, 08 May 2020 05:22:31 +0000
Message-ID: <66830.c625636638@nixpkgs.nixlore.dev>
In-Reply-To: <66830@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#issuecomment-625636638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, missed your replies above. Yes that would be nicer.

I tried looking into the autotools build but was not able to determine where the rpath comes from. The only rpath reference in the generated `Makefile` is

```make
libtclreadline.la: $(libtclreadline_la_OBJECTS) $(libtclreadline_la_DEPENDENCIES) $(EXTRA_libtclreadline_la_DEPENDENCIES) 
	$(AM_V_CCLD)$(libtclreadline_la_LINK) -rpath $(libdir) $(libtclreadline_la_OBJECTS) $(libtclreadline_la_LIBADD) $(LIBS)
```

and that should be `$out/lib`.
