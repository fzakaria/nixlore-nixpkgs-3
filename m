From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Tue, 11 Apr 2017 06:42:31 +0000
Message-ID: <24805.c293166106@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-293166106
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Python on Nix you cannot rely on ctypes and have to patch code to use an absolute path to a library.
Therefore, in this case, you will have to patch the cartopy code to use an absolute path to refer to `libgeos_c.so.1`.
