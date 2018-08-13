From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils is huge
Date: Mon, 13 Aug 2018 16:59:57 +0000
Message-ID: <44936.c412589450@nixpkgs.nixlore.dev>
In-Reply-To: <44936@nixpkgs.nixlore.dev>
References: <44936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44936#issuecomment-412589450
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c is probably right. Removing `--enable-targets=all` from binutils (but leaving it in the libaries because they shouldn't be target-specific) should fix that. It ended up being not the most useful anyways because the assembler is written differently and still target-specific, so the multi-target binutils cannot be reused for cross. We kept it on a whim as a convenience for anyone using objdump and friends on other binary formats, but didn't realize the space blow up was that bad.
