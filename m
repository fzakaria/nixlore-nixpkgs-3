From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pivx wallet pivx: 3.2.0 -> 3.4.0
Date: Tue, 27 Aug 2019 15:13:23 +0000
Message-ID: <67412.c525347696@nixpkgs.nixlore.dev>
In-Reply-To: <67412@nixpkgs.nixlore.dev>
References: <67412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67412#issuecomment-525347696
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the fast responses! Indeed, it depends on `openssl-1.0.x`, neither `openssl-1.1.x` nor any `libressl` will work. While there was some discussion about getting totally rid of `openssl` as a dependency, I wasn't able to quickly find proof of someone actually working on it, so `openssl-1.0.2` is going to stay a dep for some more time, most likely. 
From that standpoint, I'm considering this PR ready for merge, as it won't become any better in the near future. Do you have any other feedback left?

PS: I ~guess~ hope that `pivx` mostly relies on openssl code for their consensus algorithm, and not for actual SSL tunneling. In that case using an outdated version might not be such a big problem?
