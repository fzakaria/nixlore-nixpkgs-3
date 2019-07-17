From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Wed, 17 Jul 2019 19:29:49 +0000
Message-ID: <64268.c512535724@nixpkgs.nixlore.dev>
In-Reply-To: <64268@nixpkgs.nixlore.dev>
References: <64268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268#issuecomment-512535724
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, I meant NSS, I'm just thinking for quite a long time already how to improve our PAM modules and you reminded me of that :D

Yeah, that's my idea too - if we tested LDAP with NixOS tests other modules should run too. I thought you used this in daily life too because of your LDAP work.

Anyway, this seems to be tested nicely. I use it on several of my machines too. I suppose we can merge it in several days.

On July 17, 2019 8:39:24 PM GMT+03:00, Jamey Sharp <notifications@github.com> wrote:
>I think you mean NSS, not PAM, right? As far as I know nscd doesn't
>interact with PAM at all.
>
>I don't want to give any false impressions: I don't personally use
>LDAP. It just got in my way while trying to eliminate activation
>scripts, which I'm doing as part of something else entirely... I'm
>several layers down in yak shaving at this point.
>
>So beyond running the existing NixOS LDAP tests, no, I have not tried
>other NSS (or PAM) modules with these patches.
>
>That said, I expect that if the LDAP modules can work, any other NSS
>modules will too, because:
>
>- NSS modules can't be relying on creating files in `/run/nscd` because
>they're supposed to work when you aren't using `nscd` as well, so
>anything we do to that directory can't matter to them;
>- and the LDAP modules sometimes rely on reading config files as root,
>so if they can do that, other modules can access any resources they
>need at startup too.
>
>PAM configurations can be a lot more complicated so I'd definitely be
>more concerned if these patches touched that subsystem.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/64268#issuecomment-512468208

--
Nikolay.
