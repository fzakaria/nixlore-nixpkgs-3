From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.libunwind` fails to build
Date: Sun, 29 Mar 2020 08:39:53 +0000
Message-ID: <81198.c605604163@nixpkgs.nixlore.dev>
In-Reply-To: <81198@nixpkgs.nixlore.dev>
References: <81198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81198#issuecomment-605604163
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `-lgcc_s` needs to be replaced with `-lgcc_eh` in case of `stdenv.hostPlatform.isMusl`.
