From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 18:00:26 +0000
Message-ID: <56273.c466800004@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-466800004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `pkg-config` based libraries, you also need to do something similar: `s/PATH/PKG_CONFIG_PATH/` and `s/bin/lib\/pkgconfig/`. In addition, many packages have the `lib/pkgconfig` directory under dev output (eg `glib.dev` instead of `glib`) so you will need to handle that as well.
