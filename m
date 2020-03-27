From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compiling Cuda >=9.2 fails, because of hardening flags
Date: Fri, 27 Mar 2020 21:08:27 +0000
Message-ID: <83348.c605315864@nixpkgs.nixlore.dev>
In-Reply-To: <83348@nixpkgs.nixlore.dev>
References: <83348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83348#issuecomment-605315864
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a quick fix would be `#undef _FORTIFY_SOURCE`.

But maybe we shouldn't set "fortify" when `-x cuda` is provided? I've actually seen similar errors with gfortran but with "format" instead.
