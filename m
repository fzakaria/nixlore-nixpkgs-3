From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel build error: "code model kernel does not support PIC mode"
Date: Fri, 23 Sep 2016 21:44:50 +0000
Message-ID: <18895.c249309997@nixpkgs.nixlore.dev>
In-Reply-To: <18895@nixpkgs.nixlore.dev>
References: <18895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18895#issuecomment-249309997
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. Looking at the `cc-wrapper` now, hardening flags are added unconditionally to the command line. Might be more appropriate to guard that logic somehow, like we do with filtering out `march=native`.
