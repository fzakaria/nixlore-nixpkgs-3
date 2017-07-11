From: "aschmolck" <aschmolck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: add missing deps for filter-branch etc
Date: Tue, 11 Jul 2017 15:41:26 +0000
Message-ID: <27221.c314485398@nixpkgs.nixlore.dev>
In-Reply-To: <27221@nixpkgs.nixlore.dev>
References: <27221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27221#issuecomment-314485398
X-GitHub-Login: aschmolck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm  2 hours of my life gone, but I found the problem and it was trivial: `read -d ''` works, in that it sets the variable but returns a non-zero exit code which interrupts the install. I've replaced it with `$(cat <<'EOS'`
