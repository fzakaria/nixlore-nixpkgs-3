From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 14:13:26 +0000
Message-ID: <85861.c618418505@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618418505
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your coments.

I think I've found out:
- I'm using `hostmaster@mydomain` as `acme.certs.<name>.email` for the certificates, with `mydomain` replaced by the actual domain.
- This worked well with simp_le, but lego seems to create a new account for each email.
- Since I'm using 12 different email-adresses, it failed on the last two due to the max-10-accounts-per-3h-and-ip rate limit.

So:
- Will this happen at each certificate renewal, or only once during the simp_le-lego-transition?
- If this only happens during transition: Since I guess that this will not be fixed: At least a note/warning about this should be added to
  - the release notes for 20.03
  - the `acme.certs.<name>.email`-description
