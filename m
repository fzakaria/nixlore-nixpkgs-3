From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Wed, 14 Nov 2018 13:41:16 +0000
Message-ID: <49228.c438665221@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-438665221
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jan Malakhovski <notifications@github.com> writes:

> Looking at it some more:
>
> - I think
>
> -  system-sendmail = callPackage ../servers/mail/system-sendmail { };
> +  system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });

`system-sendmail` will be a dependency of `mdadm` (once
https://github.com/NixOS/nixpkgs/pull/49229 will be merged), and it's a
script that's literally just writing a file, so I'm not sure it really
deserves being `lowPrio`.

Also, from `rg sendmail pkgs`, there seem to be quite a few packages
that would benefit from using it instead of hardcoding postfix's
security wrapper path… I guess no one ever tried to use them with a
decent smtpd that doesn't rely on setuid when it doesn't need to :p

> and
>
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

Done

> - Also, about defaulting to `1h`. Would it recheck all feeds every hour or would it respect recheck time supplied by the feeds themselves? It would be unfortunate if the former. In any case, I suggest setting it to at least `12h` by default.

Honestly, I have no idea. This should be raised on [1], I guess.

Raising to 12hr sounds good to me, I had literally no idea what to put
in there by default :)

[1] https://github.com/rss2email/rss2email/issues

I've pushed the updated version with the `linux` -> `unix` and
`1h` -> `12h` changes. Thank you for your review!
