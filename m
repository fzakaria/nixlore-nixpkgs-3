From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mono needs mprotect disabled when pax is enabled
Date: Tue, 17 Jan 2017 09:46:38 +0000
Message-ID: <21944.c273068314@nixpkgs.nixlore.dev>
In-Reply-To: <21944@nixpkgs.nixlore.dev>
References: <21944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21944#issuecomment-273068314
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usual workaround is `paxmark m $out/bin/foo`, though ideally you'd patch the software to work correctly with `mprotect()` hardening.

(EDIT: also slight nitpick, it's not disabling `mprotect()`, as that'd break far more stuff than PaX does :))
