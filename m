From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Sat, 19 Sep 2020 13:57:06 +0000
Message-ID: <26561.c695216667@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-695216667
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what would the patch look like? 

This issue starts off suggesting that haskellPackages shouldn't make its own `extend`, but if I'm following correctly, it's the other way around: haskellPackages doesn't provide a custom `extend`, but it *should*.

I flailed feebly to attempt this, but never managed to succeed. As far as I can tell, whatever I was doing just got overridden, and I ended up back at `error: attribute 'override' missing,`

(Pun not intended!)
