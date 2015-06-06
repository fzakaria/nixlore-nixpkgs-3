From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive cannot compile TikZ examples any more
Date: Sat, 06 Jun 2015 09:29:05 +0000
Message-ID: <2292.c109556039@nixpkgs.nixlore.dev>
In-Reply-To: <2292@nixpkgs.nixlore.dev>
References: <2292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2292#issuecomment-109556039
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs currently works for me with trunk…

The problem is not with pdflatex per se, but with available pgf versions. 

`nix-store -qR "$(which pdflatex)" | grep -i pgf` with current NixPkgs trunk (`texLiveFull` installed) mentions `pgf-3.00`. What is the revision of nixos-unstable channel that you use?
