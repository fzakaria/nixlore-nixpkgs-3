From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix hibernation
Date: Thu, 05 Mar 2015 17:40:38 +0000
Message-ID: <6675.c77411076@nixpkgs.nixlore.dev>
In-Reply-To: <6675@nixpkgs.nixlore.dev>
References: <6675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6675#issuecomment-77411076
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat They indeed were very sparse, I have found nearly nothing on possible usages and so jumped into the kernel code to find it out ^_^.

Yeah, it doesn't allow one to do this (though now it's simpler to fix, but as @edolstra I'm somewhat opposed to supporting them). At least during my testing in VM this fixed things -- let's wait for user to confirm it. I can't say _why_ this helped, though -- from what I've read looking at the code, minor-major numbers are what's needed in the end -- but I haven't understood good enough how are device paths resolved to them internally.
