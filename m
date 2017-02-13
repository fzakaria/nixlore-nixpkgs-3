From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_oath: require OATH and pam_unix credentials to be valid
Date: Mon, 13 Feb 2017 12:19:49 +0000
Message-ID: <22724.c279372673@nixpkgs.nixlore.dev>
In-Reply-To: <22724@nixpkgs.nixlore.dev>
References: <22724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22724#issuecomment-279372673
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tomasz Czyż <notifications@github.com> writes:

> @grahamc this is very nice test set, cheers.

:) I think it would be good to have at least some tests for future PAM
modules in order to prevent this sort of issue in the future.

> I wouldn't hard code requisite, some people (like me :-) use some of
> those modules

Which modules? Some of them, I think are sufficient as a single factor.
OATH though is a pretty crappy first factor. Are you using OATH like
this?

> as alternative to password login and not two factor. I
> agree that two factor should be default one, but I would allow to
> chose the pam option. For example: `oath.pam-control =
> "require|requisite|optional|etc....". What do you think?

I'm not inclined to do the work to make this possible, because I think
it is a dangerous option to give. In general, I think our PAM module
isn't expressive enough to support such a level of configurability. I
think at some point adding an `extraConfig` option where you can just
add whatever you want would be better.
