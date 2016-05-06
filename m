From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Fri, 06 May 2016 08:46:04 +0000
Message-ID: <15227.c217386000@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-217386000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we leave both functions, then possibly (as fetching is useful also on other places than `src` directly), but still the original suggestion feels better to me, as any other fetcher could define it as well without changing other code, e.g. `fetchurl` when passed `mirror://sourceforge`. We "export" many attributes _just in case_, e.g. almost everything passed to `mkDerivation`; it doesn't seem too bad.
