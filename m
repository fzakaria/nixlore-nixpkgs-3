From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] FreeBSD support
Date: Mon, 23 Nov 2015 10:52:54 +0000
Message-ID: <10816.c158903549@nixpkgs.nixlore.dev>
In-Reply-To: <10816@nixpkgs.nixlore.dev>
References: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816#issuecomment-158903549
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres yes, I am using clang/llvm. But, I will push some commits switching to coreutils, since nixpkgs (the pcre package specifically) depend on them for patching binary files with patch(1). The manual also mentions coreutils. But on NixCon it seemed that there was consensus for making a pure stdenv for FreeBSD, which would be cross-compiled with a Linux-type compiler (which would also run on FreeBSD if binary emulation was working). That stdenv would then probably use gcc since this is what other pure stdenv's use.
