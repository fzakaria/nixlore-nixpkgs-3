From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: fix build broken by poppler update
Date: Mon, 03 Feb 2020 17:58:34 +0000
Message-ID: <79146.c581538680@nixpkgs.nixlore.dev>
In-Reply-To: <79146@nixpkgs.nixlore.dev>
References: <79146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79146#issuecomment-581538680
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the error:
```
/nix/store/jg8wgwfrj7xr5n85xg6hp5ww6ishjhdc-poppler-min-0.84.0-dev/include/poppler/poppler-config.h:142:10: fatal error: cstdio: No such file or directory
  142 | #include <cstdio> // __MINGW_PRINTF_FORMAT is defined in the mingw stdio.h
```
which seems odd to me, as this is a stdlib c++ header. But I'm not familiar with the poppler build chain. Looks fairly complex.
