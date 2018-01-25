From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addPassthru: fix argument order
Date: Thu, 25 Jan 2018 01:28:40 +0000
Message-ID: <34245.c360331171@nixpkgs.nixlore.dev>
In-Reply-To: <34245@nixpkgs.nixlore.dev>
References: <34245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34245#issuecomment-360331171
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for doing this.

The documentation change is definitely a big plus.

I do think it makes sense to flip the order back to what it was. There's a slim possibility that somebody has fixed a build by updating their calls to the new order, and that we'll just be breaking it for them *again* by flipping it back. But since the deprecation warning was there, I doubt anyone did this - anyone who was affected by this is probably using `extendDerivation` now. So, yes, I think this change makes sense, and may spare someone in the future a headache if they are just now switching a build to the latest unstable as I was.
