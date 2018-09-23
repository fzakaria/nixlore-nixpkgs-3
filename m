From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 14:50:40 +0000
Message-ID: <47222.c423822042@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423822042
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a mass-rebuild because we only use autoPatchelfHook for programs that we do not compiled from source. Many of them also have an unfree license. Statically linked means it does not use a runtime linker (e.x.: ld-linux-x86-64.so.2). patchelf will fail on those files and it also does not make any sense to set the RPATH on statically linked files because there are not libraries loaded.
