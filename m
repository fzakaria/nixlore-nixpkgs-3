From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] r-modules/generic-builder: Add missing iconv library to fix build on darwin
Date: Sat, 01 Feb 2020 13:49:34 +0000
Message-ID: <78965.c581032100@nixpkgs.nixlore.dev>
In-Reply-To: <78965@nixpkgs.nixlore.dev>
References: <78965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78965#issuecomment-581032100
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for the hint. I reverted the changes in `generic-builder.nix` and added the libconv library to the r-packages that I used and were breaking directly. In addition, I did a refactoring in a second commit (with statement scope & sorting using `sort -t '=' -k 2`).
