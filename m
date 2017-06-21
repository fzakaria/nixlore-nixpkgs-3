From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium freezes at start
Date: Wed, 21 Jun 2017 07:48:02 +0000
Message-ID: <26730.c309991777@nixpkgs.nixlore.dev>
In-Reply-To: <26730@nixpkgs.nixlore.dev>
References: <26730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26730#issuecomment-309991777
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the culprit by bisecting: https://github.com/NixOS/nixpkgs/commit/d33c4b2b4ab2f664ba9710cabcd1178cd3cac882

It must be nss or nspr updates that broke it.

Note that to be able to do this bisect, I rebased channels/nixos-17.03 on top of my branch where I had previously cherry-picked chromium updates. This is the branch where the bisect was actually done: https://github.com/ambrop72/nixpkgs/tree/chromium-bisect (in this case the breaking commit is 7248d1a97b6b001e44dc449513cd899ec8fee4bb).
