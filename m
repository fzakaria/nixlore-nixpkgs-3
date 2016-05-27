From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Fri, 27 May 2016 21:54:46 +0000
Message-ID: <15046.c222261790@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-222261790
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://people.freedesktop.org/~dbn/pkg-config-guide.html:
"On the other hand, libraries from Requires.private will only be included when static linking."

Given `pkg-config --libs` doesn't show libpcre, I believe it's something wrong with the m4 of the configure stuff:

```
$ env|grep pcre
$ pkg-config --print-errors --cflags --libs glib-2.0
-I/nix/store/dpfrpllpqmw5b9pdhshj5g3hyikw3b79-glib-2.48.1-dev/include/glib-2.0 -I/nix/store/w15z2dphj6g1kij164i74c6mvwaykf0c-glib-2.48.1/lib/glib-2.0/include -L/nix/store/w15z2dphj6g1kij164i74c6mvwaykf0c-glib-2.48.1/lib -lglib-2.0
```
