From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 25 May 2020 21:29:17 +0000
Message-ID: <79842.rc430079118@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc400994893@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc400994893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r430079118
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liberfa/default.nix b/pkgs/development/libraries/liberfa/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  configureFlags = [ "--enable-shared" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A C library containing key algorithms for astronomy, and is based on the SOFA library published by the International Astronomical Union (IAU).";
> +    homepage = "https://github.com/liberfa/erfa";
> +    license = "https://github.com/liberfa/erfa/blob/master/LICENSE";

@doronbehar technically parsable with nix yes, but a URL doesn't provide much practical value when parsed with nix. `free` would actually be more valuable, since you could at least sort packages on whether they're free/unfree.

I think with "of the same format" it is meant that you should just define a license attrset inline. That could for example be modeled after this entry in `licenses.nix`:

```nix
  epson = {
    fullName = "Seiko Epson Corporation Software License Agreement for Linux";
    url = "https://download.ebz.epson.net/dsc/du/02/eula/global/LINUX_EN.html";
    free = false;
  };
```
