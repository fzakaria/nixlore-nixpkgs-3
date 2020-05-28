From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Thu, 28 May 2020 18:45:44 +0000
Message-ID: <73795.c635528527@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-635528527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu 

> I think there is a regression with the patches in this PR; now system-installed fonts are no longer properly found (they were before).

Then this works as intended.

We can either have a hermetic package as introduced here, or we need to accept that there might be errors when the host fontconfig configuration does not match the fontconfig used by the package. As always, there is no good answer when trading purity for functionality, and we need to choose the variant that better suits our goals.
