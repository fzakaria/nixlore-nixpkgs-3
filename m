From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 13:12:51 +0000
Message-ID: <20016.c257289941@nixpkgs.nixlore.dev>
In-Reply-To: <20016@nixpkgs.nixlore.dev>
References: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257289941
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can take a look at this, it looks like it should be easy to fix. Looks
like it's just complaining because there are slashes in the name; the fix
for that is probably just to call baseNameOf on derivation name for the
layer. Can you give an example which I can build that has no
non-nixpkgs dependencies?

On Monday, October 31, 2016, Tobias Pflug notifications@github.com wrote:

> Only fix I can provide for this right now is to revert the breaking
> changes: holidaycheck@a24fac3
> https://github.com/holidaycheck/nixpkgs/commit/a24fac3ee18fbfc0a00886c462551e7c05fad547
> 
> Makes me wonder if we could add a proper test for this.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257287351,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AE2wtyA5Tp_ZiP0VvTLX6VpGxjc21h_Pks5q5eYqgaJpZM4Kk6y_
> .

## 

-- Allen
