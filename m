From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslsplit: init at 0.5.5
Date: Wed, 14 Aug 2019 10:01:04 +0000
Message-ID: <63922.rc313797145@nixpkgs.nixlore.dev>
In-Reply-To: <63922.rc309626981@nixpkgs.nixlore.dev>
References: <63922@nixpkgs.nixlore.dev> <63922.rc309626981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63922#discussion_r313797145
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sslsplit/default.nix b/pkgs/tools/networking/sslsplit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    sha256 = "1zl6058ls591w3qizzgns8nb9d0n7mwygda2l3wis9jlfzj92mis";
> +  };
> +
> +  buildInputs = [ openssl libevent libpcap libnet zlib ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"

Here is the install target from of this package's 0.5.4 release's GNUMakefile,

```
install: $(TARGET) $(TARGET).conf $(TARGET).1 $(TARGET).conf.5
        test -d $(DESTDIR)$(PREFIX)/bin || $(MKDIR) -p $(DESTDIR)$(PREFIX)/bin
        test -d $(DESTDIR)$(PREFIX)/$(TARGET) || \
                $(MKDIR) -p $(DESTDIR)$(PREFIX)/sslsplit
        test -d $(DESTDIR)$(PREFIX)/$(MANDIR)/man1 || \
                $(MKDIR) -p $(DESTDIR)$(PREFIX)/$(MANDIR)/man1
        test -d $(DESTDIR)$(PREFIX)/$(MANDIR)/man5 || \
                $(MKDIR) -p $(DESTDIR)$(PREFIX)/$(MANDIR)/man5
        test -d $(DESTDIR)/var/log/$(TARGET) || \
                $(MKDIR) -p $(DESTDIR)/var/log/$(TARGET)
        test -d $(DESTDIR)/var/run/$(TARGET) || \
                $(MKDIR) -p $(DESTDIR)/var/run/$(TARGET)
        $(INSTALL) $(BINOWNERFLAGS) -m $(BINMODE) \
                $(TARGET) $(DESTDIR)$(PREFIX)/bin/
        $(INSTALL) $(CNFOWNERFLAGS) -m $(CNFMODE) \
                $(TARGET).conf \
                $(DESTDIR)$(PREFIX)/$(TARGET)/$(TARGET).conf.sample
        $(INSTALL) $(MANOWNERFLAGS) -m $(MANMODE) \
                $(TARGET).1 $(DESTDIR)$(PREFIX)/$(MANDIR)/man1/
        $(INSTALL) $(MANOWNERFLAGS) -m $(MANMODE) \
                $(TARGET).conf.5 $(DESTDIR)$(PREFIX)/$(MANDIR)/man5/

```

`$(DESTDIR)/var/log/$(TARGET)` path is hardcoded. So I will need to set `$DESDIR` anyway. That's why I only set `$DESTDIR`.

This has been fixed (see https://github.com/droe/sslsplit/issues/251). But it is still not been tagged for release yet.
