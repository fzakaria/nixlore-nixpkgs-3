From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: strongswan depends on GCC
Date: Mon, 29 May 2017 10:12:59 +0000
Message-ID: <26159.c304626080@nixpkgs.nixlore.dev>
In-Reply-To: <26159@nixpkgs.nixlore.dev>
References: <26159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26159#issuecomment-304626080
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for note, this is the cause of `dontPatchELF`: https://github.com/NixOS/patchelf/issues/45. Seems quite hard to fix in patchelf, most likely the package source should be checked if the export of the `lib` symbol is intentional, which I doubt it is.
