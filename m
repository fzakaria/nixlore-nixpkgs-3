From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Switch to gcc 5
Date: Mon, 11 May 2015 14:08:59 +0000
Message-ID: <7807.c100919251@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807#issuecomment-100919251
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The C++ ABI change shouldn't be a problem, IMHO. [As explained](https://gcc.gnu.org/onlinedocs/libstdc++/manual/using_dual_abi.html), the old ABI is kept with the old linking names, and a new one is added. You choose by #defining a macro, so we could even make it use the old ABI by default, but I don't see a reason for that.

In the docs on changes for both 4.9 and 5, I don't see anything likely to cause larger problems, but OTOH undiscovered-bug potential seems hard to predict.
