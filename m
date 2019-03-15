From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: include gdb as a propagated input
Date: Fri, 15 Mar 2019 14:39:44 +0000
Message-ID: <57590.c473311542@nixpkgs.nixlore.dev>
In-Reply-To: <57590@nixpkgs.nixlore.dev>
References: <57590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57590#issuecomment-473311542
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram works but it would be even better if you could just patch the software to hardcode the path of gdb at build time. That would be more idiomatic Nix, would be slightly more reliable, and would remove the unnecessary shell script wrapper.

Hopefully rr only actually has the string "gdb" in one place, which it uses to look gdb up on PATH; in which case you can just replace that string with the full Nix path.
