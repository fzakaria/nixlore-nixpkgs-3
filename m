From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection-1.52.1: cairo-1.0.typelib contains non-absolute path
Date: Sat, 20 Jan 2018 14:37:31 +0000
Message-ID: <34080.c359175920@nixpkgs.nixlore.dev>
In-Reply-To: <34080@nixpkgs.nixlore.dev>
References: <34080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34080#issuecomment-359175920
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libraries should always be hardcoded.

>  Though there might be a problem with increased closure size?

What are the sizes with and without the change? 

> The issue is that the `cairo` is not really needed by `gobjectIntrospection`, only by the single GIR/typelib file.

I'm not familiar with this code, but maybe we can put it in a separate output.
