From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Can rustc use `llvm_latest` instead of `llvm9`?
Date: Thu, 14 May 2020 22:11:52 +0000
Message-ID: <87847.c628913017@nixpkgs.nixlore.dev>
In-Reply-To: <87847@nixpkgs.nixlore.dev>
References: <87847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87847#issuecomment-628913017
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, upstream is currently using LLVM 9. Their PR to switch to 10 (https://github.com/rust-lang/rust/pull/67759) was opened on Dec 31 and looks like it's getting close to merging now. That 4.5-month delay seems like a pretty good sign that immediately switching to new LLVMs is likely to cause regressions, so maybe best to wait?

It's worse on Darwin, by the way, where `rustc` alone requires LLVM 5 (see #87443), two copies of LLVM 7 (blame stdenv, see #87583), and LLVM 9.
