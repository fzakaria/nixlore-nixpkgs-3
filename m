From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: include gdb as a propagated input
Date: Thu, 14 Mar 2019 20:13:37 +0000
Message-ID: <57590.c473042198@nixpkgs.nixlore.dev>
In-Reply-To: <57590@nixpkgs.nixlore.dev>
References: <57590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57590#issuecomment-473042198
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I probably missed this because I normally have gdb in my `environment.systemPackages` on my development machines.

Hmmm, I wonder if it might be better to actually use `wrapProgram` to add `gdb` to the prefix of `$PATH` -- generally *I*, at least, like to not pollute "extra" paths into your user environment through `propagated*` inputs if possible. Or maybe we could `substituteInPlace` on the source (but `wrapProgram` is more robust)...
