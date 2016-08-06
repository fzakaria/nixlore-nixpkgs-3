From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 11.2.2 -> 12.0.1
Date: Sat, 06 Aug 2016 08:35:39 +0000
Message-ID: <17495.c238012940@nixpkgs.nixlore.dev>
In-Reply-To: <17495@nixpkgs.nixlore.dev>
References: <17495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17495#issuecomment-238012940
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a regression: llvm reference is retained from the main output after this PR. EDIT: it's apparently because some parts of drivers get to `$out` instead of `$drivers`.
