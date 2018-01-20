From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection-1.52.1: cairo-1.0.typelib contains non-absolute path
Date: Sat, 20 Jan 2018 14:51:02 +0000
Message-ID: <34080.c359176758@nixpkgs.nixlore.dev>
In-Reply-To: <34080@nixpkgs.nixlore.dev>
References: <34080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34080#issuecomment-359176758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the sizes with and without the change?

How do I measure it? `du -sclh (nix-store -qR (nix-build -A gobjectIntrospection)) | grep total`? In that case it is 41M → 56M.

> I'm not familiar with this code, but maybe we can put it in a separate output.

That would work but we would need to check all packages depending on `gobjectIntrospection` if they use the cairo typelib. And could only be found out during runtime.
