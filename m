From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 09:06:44 +0000
Message-ID: <26951.c311907935@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311907935
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the way we pass buildInputs is guaranteed to break down in case 
of prefix with spaces. Also, CFLAGS etc.

So NixPkgs doesn't even have a clear plan to support arbitrary prefix.

Maybe the modern versions of Nix with improved string manipulation make
it possible to be more robust, but it doesn't seem to be a current 
priority.
