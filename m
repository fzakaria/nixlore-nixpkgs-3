From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nauty: disable cpu feature detection
Date: Thu, 04 Apr 2019 13:08:34 +0000
Message-ID: <58961.c479889688@nixpkgs.nixlore.dev>
In-Reply-To: <58961@nixpkgs.nixlore.dev>
References: <58961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58961#issuecomment-479889688
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure if `clz` is based on a cpu feature. nauty's configure script checks for a cpu feature and for gcc support for `popcnt` but only for gcc support for `clz`.

If anyone know more here we may be able to get away with only disabling `popcnt`.
