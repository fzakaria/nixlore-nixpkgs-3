From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 11:23:06 +0000
Message-ID: <33459.c355740596@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-355740596
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand this. The webkit module is only supposed to be build when `WEBKIT_FOUND` is true:

https://github.com/libproxy/libproxy/blob/5924d4223e2b7238607749d977c0a878fe33cdbc/libproxy/cmake/modules.cmk#L47

https://github.com/libproxy/libproxy/blob/5924d4223e2b7238607749d977c0a878fe33cdbc/libproxy/cmake/pxmodule.cmk#L8-L28

And that would need to be set here:

https://github.com/libproxy/libproxy/blob/5924d4223e2b7238607749d977c0a878fe33cdbc/libproxy/cmake/modules/pacrunner_webkit.cmk#L10-L13
