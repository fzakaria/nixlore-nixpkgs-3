From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Fri, 14 Apr 2017 17:54:58 +0000
Message-ID: <24805.c294202170@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-294202170
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, now I see. Shapely has a function `load_dll` which loads a shared library. It first tries to find the library name, and then it checks the list of fallback names. Looking at the patch we have in Nixpkgs we pass the full library via the list of fallback names. That's why it fails initially but can be found afterall.

So, that means your issue *is* solved so now I can close this :)
