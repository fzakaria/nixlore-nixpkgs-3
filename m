From: "ricilake" <ricilake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: flex-2.6.4: 1 advisory
Date: Sun, 30 Aug 2020 20:28:17 +0000
Message-ID: <55386.c683466784@nixpkgs.nixlore.dev>
In-Reply-To: <55386@nixpkgs.nixlore.dev>
References: <55386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55386#issuecomment-683466784
X-GitHub-Login: ricilake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this a vulnerability, precisely? The bug is a stack overflow in the flex lexer generator. Flex is not a system service; it is a development tool. If flex crashes while creating a lexical analyser, the lexical analyser simply doesn't get created. In this sense, it is exactly analogous to an ICE in GCC or clang. Are those flagged as vulnerabilities?

I'm not saying this is not a bug, and it would of course be nice to have a fix. But it's not a security issue afaics.
