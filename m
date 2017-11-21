From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 21 Nov 2017 15:17:57 +0000
Message-ID: <30484.c346058453@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-346058453
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only pdf2djvu had correct logic that was overridden by the presence of `WINDRES` environment variable; other projects just assumed that if `windres` is in `PATH` they are on Windows. Since this affects just 5 projects, let's keep it as it is.
