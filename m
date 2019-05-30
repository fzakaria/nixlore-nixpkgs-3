From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK31: 3.1.0 -> 3.1.2
Date: Thu, 30 May 2019 12:10:22 +0000
Message-ID: <62147.c497308344@nixpkgs.nixlore.dev>
In-Reply-To: <62147@nixpkgs.nixlore.dev>
References: <62147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62147#issuecomment-497308344
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible, but it would involve complex filtering on the `configureFlags` attribute, which is fragile and creates inter-dependencies between 3.0 and 3.1. Given that the scripts changed meaningfully between versions, I would argue that having entirely separate derivations is the cleanest option here. Additionally, 2.8, 2.9 and 3.0 are all entirely independent files already, it was only 3.1 that differed.
