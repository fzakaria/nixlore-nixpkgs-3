From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 01 Apr 2019 15:54:23 +0000
Message-ID: <43795.c478637451@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-478637451
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to check if the size of executables can be further reduced by adding the `-ffunction-sections` to all gcc invocations (which is like GHC's `-split-sections` but for C code, turning each function into an individual section that can be discarded at link time).

Can anybody tell me how I could add this flag to all GCC invocations done in nix builds?
