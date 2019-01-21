From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin llvm failure on staging-next
Date: Mon, 21 Jan 2019 09:37:55 +0000
Message-ID: <54370.c456007580@nixpkgs.nixlore.dev>
In-Reply-To: <54370@nixpkgs.nixlore.dev>
References: <54370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54370#issuecomment-456007580
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of Optional, that's the cause of this failure (not for the reasons I mentioned re:Nix, that's something probably best "fixed" in Nix itself)-- and haven't checked but since the fix for crashery (#54122) patches LLVM's Optional header ... that sure seems like the culprit.  Since this was the patch proposed by upstream for use I wonder what's wrong? And sorry for the breakage! :3

------

I gotta run but just so y'all have the relevant information handy, as far as I know anyway:

* https://bugs.llvm.org/show_bug.cgi?id=39427
* https://lists.llvm.org/pipermail/llvm-dev/2018-December/128246.html
* https://reviews.llvm.org/D54540

EDIT: maybe this: https://reviews.llvm.org/D54472
