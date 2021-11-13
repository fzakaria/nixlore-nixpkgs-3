From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64
Date: Sat, 13 Nov 2021 08:53:23 +0000
Message-ID: <88616.c967853414@nixpkgs.nixlore.dev>
In-Reply-To: <88616@nixpkgs.nixlore.dev>
References: <88616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88616#issuecomment-967853414
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the fact we always pass `--target` which prevents rust from detecting that we're trying to build for the host and not trying to cross compile: https://github.com/rust-lang/cargo/issues/5754#issuecomment-406806225.

The fix is to delete the cross compilation configuration as in https://github.com/NixOS/nixpkgs/pull/107237, we configure cross compilation differently in nixpkgs anyway.
