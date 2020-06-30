From: "GregorySchwartz" <GregorySchwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using inline-r error "dyld: Library not loaded: libR.dylib"
Date: Tue, 30 Jun 2020 20:49:06 +0000
Message-ID: <34202.c652035427@nixpkgs.nixlore.dev>
In-Reply-To: <34202@nixpkgs.nixlore.dev>
References: <34202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34202#issuecomment-652035427
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I'm getting a similar error with the same package, but for `libRblas.dylib` instead. I think it may be the same issue, as `otool` seems to report it as relative, so I think `libRblas.dylib` needs the same treatment as `libR.dylib` with `install_name`.
