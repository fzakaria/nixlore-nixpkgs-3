From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mono needs mprotect disabled when pax is enabled
Date: Tue, 17 Jan 2017 22:58:09 +0000
Message-ID: <21944.c273328077@nixpkgs.nixlore.dev>
In-Reply-To: <21944@nixpkgs.nixlore.dev>
References: <21944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21944#issuecomment-273328077
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absent build-time configuration to tweak/disable problematic features, patching may be nontrivial. I can't say what it'd involve for mono. PaX is pretty strict about runtime codegen so it's probably more economical to just disable it for the software in question.

It's unfortunate that per-executable PaX protections are usually disabled for stuff that could use it the most (e.g., firefox), but that's just the way of things ... If you care to, you can bug upstream, they'd be better able to advise you.
