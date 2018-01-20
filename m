From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection-1.52.1: cairo-1.0.typelib contains non-absolute path
Date: Sat, 20 Jan 2018 14:32:30 +0000
Message-ID: <34080.c359175645@nixpkgs.nixlore.dev>
In-Reply-To: <34080@nixpkgs.nixlore.dev>
References: <34080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34080#issuecomment-359175645
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the `cairo` is not really needed by `gobjectIntrospection`, only by the single GIR/typelib file. It would make more sense if the typelib were part of the `cairo` package but apparently we cannot have nice things.
