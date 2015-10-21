From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Wed, 21 Oct 2015 09:24:57 +0000
Message-ID: <10496.c149833167@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149833167
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current theory is that kernel would return `-EINVAL` from any syscall which tries to operate with non-mapped in the userspace UIDs. I've yet to find a definitive source on this, but if that's the case, it should be harmless to just patch `fakeroot` to handle `EINVAL` just like `EPERM`.
