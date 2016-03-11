From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Fri, 11 Mar 2016 23:43:19 +0000
Message-ID: <13809.c195604789@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-195604789
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing meta.homepage urls to use https is probably good since it's going to be accessed by humans but please don't spam existing PRs. If you feel strongly about this then it's better submit your own PRs.

For source urls, I believe that link stability is more important than using SSL. We already have a protection mechanism in place that is secure. HTTPS is more computationally expensive, takes longer to establish a connection and is also more likely to fail due to expired certificates and such. I believe solving this is best done by adding another mirror backend like ipfs.
