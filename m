From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] closure-size: move ncurses utilities to $out
Date: Mon, 01 Feb 2016 17:11:42 +0000
Message-ID: <12746.c178073224@nixpkgs.nixlore.dev>
In-Reply-To: <12746@nixpkgs.nixlore.dev>
References: <12746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12746#issuecomment-178073224
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binaries depend on `lib` which depends on `out`. We should be able to put them to `lib` without any problems. I'm not sure if anything uses the terminfo data and not the libs &ndash; if not, it might be better to join those...
