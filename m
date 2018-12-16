From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Sun, 16 Dec 2018 20:11:46 +0000
Message-ID: <52112.c447672003@nixpkgs.nixlore.dev>
In-Reply-To: <52112@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#issuecomment-447672003
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is used entirely without modification, I think it might make sense to symlink rather than copying `$src` to `$out`, thus avoiding duplication of all the files. In fact, if fetchFromGitHub allowed custom metadata it could just be used without another derivation wrapping it at all…
