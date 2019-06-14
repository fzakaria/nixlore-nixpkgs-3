From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support libGL in non-NixOS Nixpkgs
Date: Fri, 14 Jun 2019 03:37:56 +0000
Message-ID: <62169.c501956102@nixpkgs.nixlore.dev>
In-Reply-To: <62169@nixpkgs.nixlore.dev>
References: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169#issuecomment-501956102
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 I looked into `dlmopen()` too. I think it could form part of a solution, and further digging turned up libcapsule, which @dezgeg mentioned in #9415. It looks promising. There are still some limitations, mainly as a direct result of limitations in glibc's implementation of `dlmopen()`, but a solution built on top of libcapsule _could_ likely work in nearly every case despite that.
