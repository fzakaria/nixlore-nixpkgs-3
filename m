From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 21:46:46 +0000
Message-ID: <21751.c997466825@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997466825
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error happens with a nix build, but to access log file I did `nix develop nixpkgs#singular` and ran `genericBuild`. If you want to reproduce the error, comment the `AX_PROG_CC_FOR_BUILD` revert patch in the Singular derivation (the `config.log` for the failing build is in the `omalloc` dir). I should have created a new issue to avoid confusion, sorry about that! I don't think the user environment matters in my case, but I could be wrong, just the part about the unwrapped compilers being exposed by the wrapper. Let me know if there's any info I can provide!
