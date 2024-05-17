From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mask `hostname`, `whoami` and `date` in builds
Date: Fri, 17 May 2024 21:54:36 +0000
Message-ID: <22849.c2118425993@nixpkgs.nixlore.dev>
In-Reply-To: <22849@nixpkgs.nixlore.dev>
References: <22849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22849#issuecomment-2118425993
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best solution IMHO is to remove the nondeterminism at the source with something like [hermit](https://github.com/facebookexperimental/hermit), so no matter what upstream does, the result is going to be reproducible.
