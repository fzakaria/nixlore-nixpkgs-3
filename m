From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Sat, 04 Mar 2017 00:49:27 +0000
Message-ID: <23432.c284110521@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432#issuecomment-284110521
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Oh, I'm with you on this. But wine seems to need that (Windows had 32-bit for couple of decades) and some legacy software may require that too. This change probably shouldn't bloat things too much (extra bloat might happen in clang as it seems to cleverly detect universal libSystem and builds an i386 runtime as well).

@LnL7 win32 seem to need 32 bit wine libraries to be natively called from 32 bit windows software, I don't know details, though. About your second point: I had exactly the same question about x86_64 symbols that were already there ;) In my commit I add gen_symb_lists.sh script, which I used to generate the i386 symbols. But it also generates x86_64 symbols and when I run it on my 10.11.6 system, it suggests that a few more can be added there.
