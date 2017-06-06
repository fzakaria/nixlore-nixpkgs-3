From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add valgrind support
Date: Tue, 06 Jun 2017 12:50:53 +0000
Message-ID: <26418.c306476187@nixpkgs.nixlore.dev>
In-Reply-To: <26418@nixpkgs.nixlore.dev>
References: <26418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26418#issuecomment-306476187
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a suppression file, it's code within mesa that informs valgrind that XYZ memory is ok to access — see discussion in #25917. Since libdrm already depends on valgrind-light now (b4bb39642e80205355593468d8514c7e6a27d96a), mesa does anyway.
