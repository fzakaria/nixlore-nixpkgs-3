From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid kernel sources reference in a kernel module closure
Date: Thu, 18 Jan 2018 14:53:44 +0000
Message-ID: <34006.c358670056@nixpkgs.nixlore.dev>
In-Reply-To: <34006@nixpkgs.nixlore.dev>
References: <34006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34006#issuecomment-358670056
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it install .o files? That shouldn't be needed.

But if it ends up in the .ko as well, then objdump, nm are your friends. Or looking for at the source file corresponding to the .o file or the uaccess.h file instead. Probably there's a `__FILE__` reference somewhere.
