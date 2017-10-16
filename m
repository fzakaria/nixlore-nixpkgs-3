From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Mon, 16 Oct 2017 09:09:41 +0000
Message-ID: <30462.c336826750@nixpkgs.nixlore.dev>
In-Reply-To: <30462@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#issuecomment-336826750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm. This now fails when building `leksah` due to multiple versions of `haskell-gi-overloading` being pulled in:

```
Warning: This package indirectly depends on multiple versions of the same
package. This is highly likely to cause a compile failure.
package ltk-0.16.1.0 requires haskell-gi-overloading-0.0
package gi-pango-1.0.15 requires haskell-gi-overloading-1.0
package gi-gtk-3.0.17 requires haskell-gi-overloading-1.0
package gi-gobject-2.0.15 requires haskell-gi-overloading-1.0
package gi-glib-2.0.14 requires haskell-gi-overloading-1.0
package gi-gio-2.0.14 requires haskell-gi-overloading-1.0
package gi-gdkpixbuf-2.0.14 requires haskell-gi-overloading-1.0
package gi-gdk-3.0.14 requires haskell-gi-overloading-1.0
package gi-cairo-1.0.14 requires haskell-gi-overloading-1.0
package gi-atk-2.0.14 requires haskell-gi-overloading-1.0
```
