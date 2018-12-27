From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: openclipart integration is broken
Date: Thu, 27 Dec 2018 14:14:33 +0000
Message-ID: <52963.c450158074@nixpkgs.nixlore.dev>
In-Reply-To: <52963@nixpkgs.nixlore.dev>
References: <52963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52963#issuecomment-450158074
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it may be a packaging bug after all. Look at this grep:

```
$ grep -rn -exclude="*.po" "TLS support is not available" glib-2.58.1/ glib-networking-2.58.0/
glib-2.58.1/gio/gdummytlsbackend.c:195:		       _("TLS support is not available"));
glib-2.58.1/gio/gdummytlsbackend.c:317:		       _("TLS support is not available"));
glib-2.58.1/gio/gdummytlsbackend.c:419:                       _("DTLS support is not available"));
glib-2.58.1/gio/gdummytlsbackend.c:509:                       _("TLS support is not available"));
```

The message only appears in the glib tree, in the gdummytlsbackend.c file. No matches from glib-networking, which AFAIK, provides TLS support.
