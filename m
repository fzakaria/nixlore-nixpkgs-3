From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: use minimal python to bootstrap clang
Date: Sun, 11 Dec 2016 18:27:07 +0000
Message-ID: <21078.c266298221@nixpkgs.nixlore.dev>
In-Reply-To: <21078@nixpkgs.nixlore.dev>
References: <21078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21078#issuecomment-266298221
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we want this? Are those dependencies a problem? Is it for the closure size? While it is possible with this change to reduce the closure size, it will typically require more building.

Earlier we got rid of the 'small' Python with the modules because it was causing a lot of confusion. It will need to be clear then that this derivation should typically not be used or we end up with the previous scenario.

Is it necessary to copy the 2.7 expression? I suppose passing `null` a bunch of times would be sufficient.
