From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin llvm failure on staging-next
Date: Mon, 21 Jan 2019 09:33:54 +0000
Message-ID: <54370.c456006289@nixpkgs.nixlore.dev>
In-Reply-To: <54370@nixpkgs.nixlore.dev>
References: <54370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54370#issuecomment-456006289
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if Darwin used a newer toolchain this wouldn't be a problem? :yum: 

See #49402 for some discussion re:why that hasn't happened yet-- seems easy fodder for anyone with a Darwin builder... :innocent:

But yeah this can't stand obviously :).

-----

FWIW anyone using a clang/libcxx stdenv and upgrades past LLVM 5 will no longer be able to build Nix itself-- due to its use of Optional and libcxx's stance on what "experimental" means.  Long known issue but hasn't been causing enough problems to motivate fixing just yet I think :).
