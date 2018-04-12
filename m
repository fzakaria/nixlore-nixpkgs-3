From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asciidoctor: 1.5.6.1 -> 1.5.6.2, also add mathematical and coderay
Date: Thu, 12 Apr 2018 11:13:30 +0000
Message-ID: <38640.c380768910@nixpkgs.nixlore.dev>
In-Reply-To: <38640@nixpkgs.nixlore.dev>
References: <38640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38640#issuecomment-380768910
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 what happens if patchelf is missing, is asciidoctor still working unless that extension is being used?

Darwin uses Mach-O instead of ELF for executables so you could try `postFixup = lib.optionalString isLinux "..."`
