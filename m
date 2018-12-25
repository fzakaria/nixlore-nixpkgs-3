From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils: exposes its own libraries on the linker's default search path
Date: Tue, 25 Dec 2018 04:40:22 +0000
Message-ID: <52553.c449800236@nixpkgs.nixlore.dev>
In-Reply-To: <52553@nixpkgs.nixlore.dev>
References: <52553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52553#issuecomment-449800236
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pbogdan/nixpkgs/commit/8def94db9215757da18c7dca26fc0b80a908025e clears the default search path completely - which seems like a desirable property - although `noSysDirs` becomes a bit of a misnomer (to mean "whatever `binutils` happens to include by default" when not enabled).
Incidentally, and that's probably a separate issue, stdenvs on platforms where `noSysDirs` is not enabled (`x86_64-freebsd` for example) don't appear to even evaluate on 18.09 or master (for what appear to be unrelated reasons).
