From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 80: shadow-4.8: 1 advisory
Date: Thu, 12 Mar 2020 20:34:44 +0000
Message-ID: <77270.c598406318@nixpkgs.nixlore.dev>
In-Reply-To: <77270@nixpkgs.nixlore.dev>
References: <77270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77270#issuecomment-598406318
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure here but IIUC the problem exists only when shadow is compiled with `--with-libpam` which is not the case in nixpkgs. According to `ldd` the setuid-wrapped binaries from shadow are not linked against libpam either.
