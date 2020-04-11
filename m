From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC does not compile on pkgsMusl after the ld.gold change
Date: Sat, 11 Apr 2020 19:34:45 +0000
Message-ID: <84670.c612497890@nixpkgs.nixlore.dev>
In-Reply-To: <84670@nixpkgs.nixlore.dev>
References: <84670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84670#issuecomment-612497890
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it sounds like the proposed workaround would be to link all executables with `-fPIE`. As a user given the choice between this workaround and falling back to BFD LD, I would probably prefer the former. gold is just that much faster.
