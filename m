From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't force-break SSL applications in shells
Date: Sun, 22 May 2016 10:15:03 +0000
Message-ID: <15571.c220824585@nixpkgs.nixlore.dev>
In-Reply-To: <15571@nixpkgs.nixlore.dev>
References: <15571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15571#issuecomment-220824585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, setting `$SSL_CERT_FILE` explicitly in your environment would achieve that (e.g. in `~/.profile`), as without `--pure` the variable would get passed and stdenv code wouldn't touch it... but it doesn't feel like good solution either.
