From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Sun, 18 Apr 2021 09:56:00 +0000
Message-ID: <49894.c821965847@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-821965847
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kha I see, thanks! 

FTR I just ended up writing an ad-hoc wrapper derivation for ccache+distcc inside the relevant default.nix for now.  It does not run into the response file issue -- I guess because my wrappers do the simplest thing by ending with "exec ccache clang [...]".

(Which leads me to wonder if the nixpkgs cc wrapper magic design is really a good fit here at all -- it is already not the easiest thing to grok, and fixing it properly for ccache would only add complexity)
