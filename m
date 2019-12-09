From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 05:48:32 +0000
Message-ID: <75328.c563074335@nixpkgs.nixlore.dev>
In-Reply-To: <75328@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#issuecomment-563074335
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Done, I left the arrays as-is because I don't like the 1/line look, if I must I will change it.

I simplified the `makeDesktopItem` and `patchelf` stuff, I'd like a suggestion on how to lift the default-toolkit selection off of the script portion, it looks dirty and it's hard to read.

I mean the
```Nix
    "--enable-default-toolkit=cairo-gtk${if gtk3Support then "3${lib.optionalString waylandSupport "-wayland"}" else "2"}"
```
line.
