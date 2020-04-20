From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mscgen: fix build
Date: Mon, 20 Apr 2020 13:35:28 +0000
Message-ID: <85580.c616557418@nixpkgs.nixlore.dev>
In-Reply-To: <85580@nixpkgs.nixlore.dev>
References: <85580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85580#issuecomment-616557418
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then there is this notice when the tests beeing run
> 
> ```
> Warning: Optional UTF-8 byte-order-mark detected at start of input, but mscgen
>          was not configured to use FreeType for text rendering.  Rendering of
>          UTF-8 characters in PNG output may be incorrect.
> ```
> 
> Since you added `freetype` you might want to add
> 
> ```
> configureFlags = [ "--with-freetype" ]
> ```
> 
> and fix the `Error: gdoTextWidth: Problem doing text layout (GDFONTPATH=)`
> or simply leave `freetype` out of dependencies.

Thank you.
I gave this a shot but no quick win in sight, so removed freetype dependency entirely in 3a7dca99
