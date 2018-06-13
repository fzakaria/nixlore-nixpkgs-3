From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ispell fails to build on Darwin
Date: Wed, 13 Jun 2018 22:48:13 +0000
Message-ID: <41948.c397112315@nixpkgs.nixlore.dev>
In-Reply-To: <41948@nixpkgs.nixlore.dev>
References: <41948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41948#issuecomment-397112315
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ispell `README` file:

>  If you used the generic local.h file and are using a USG-style system (Linux, IRIX, HP-UX, Solaris, etc):
> Edit local.h and change:
> #undef USG
> to:
> #define USG

So the `postPatch` should not add `#define USG` to `local.h` on Darwin.
