From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Fri, 16 Sep 2016 09:01:41 +0000
Message-ID: <18209.c247552438@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-247552438
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just fixed `x42-plugins` in master by removing `xz` from `buildInputs`. Strangely the fix doesn't work in `release-16.09`. Is there a difference in the stdenv that may cause this?

Edit: `x42-plugins` in `release-16.09` works fine _without_ cherry-picking ccd7d204e10e4efc0606efb25df0242776413480 from master on my machine. The reproduced build from Hydra (https://hydra.nixos.org/build/40671510) also works fine here.
