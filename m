From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Mon, 29 May 2017 06:38:59 +0000
Message-ID: <25658.c304584069@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-304584069
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl That my fix for Darwin was not working was not a mystery because I had forgotten to actually include `gcc` in the `buildInputs`! Now testing this solution again. If it doesn't work I'll try instead to patch the file you mentioned to explicitly use `stdenv.cc`.
I'm still really surprised that https://nixos.org/nixpkgs/manual/#sec-tools-of-stdenv makes no mention that GNU gcc can alternatively be clang.

I have now moved patdiff in `tools/misc`. @Profpatsch let me know if you think the location is OK.
