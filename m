From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: revert default back to go_1_6
Date: Wed, 24 Aug 2016 23:28:51 +0000
Message-ID: <17967.c242239487@nixpkgs.nixlore.dev>
In-Reply-To: <17967@nixpkgs.nixlore.dev>
References: <17967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17967#issuecomment-242239487
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forcing Go 1.6 on Linux & NixOS won't help Darwin get the package ported any quicker.

Worse, the default namespace determines what's being used to build go packages. Since go saw performance improvements in 1.7, staying with 1.6 will needlessly waste hydra's time.
