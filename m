From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next that includes gcc8
Date: Sun, 08 Sep 2019 14:29:50 +0000
Message-ID: <68244.c529207797@nixpkgs.nixlore.dev>
In-Reply-To: <68244@nixpkgs.nixlore.dev>
References: <68244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-529207797
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a regression from f7e28bf5d8181926e600a222cb70180519d09726. Looking at the changeset `setuptools` is no longer propagated and thus no longer added to the wrapper/injected. While this is desirable long-term, I did not intend to do this right now because this will cause more run-time issues. I can push a fix directly but this will cause a whole new rebuild again.
