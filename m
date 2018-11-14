From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Wed, 14 Nov 2018 15:52:37 +0000
Message-ID: <49228.c438711741@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-438711741
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> -  system-sendmail = callPackage ../servers/mail/system-sendmail { };
>> +  system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
>
> `system-sendmail` will be a dependency of `mdadm` (once
> https://github.com/NixOS/nixpkgs/pull/49229 will be merged), and it's a
> script that's literally just writing a file, so I'm not sure it really
> deserves being `lowPrio`.

`lowPrio` AFAIU lowers the priority for `buildEnv` and such, i.e. with `lowPrio` it should not override other `sendmail`s if you install several of them into `systemPackages`, which seems like a good idea to me.

> Also, from `rg sendmail pkgs`, there seem to be quite a few packages
> that would benefit from using it instead of hardcoding postfix's
> security wrapper path… I guess no one ever tried to use them with a
> decent smtpd that doesn't rely on setuid when it doesn't need to :p

Yes, I agree, I also grepped over `nixos` folder and got a bit discouraged by the amount of `sendmail` hackery there. Looking at the first few I wanted to propose to fix them too, but then it turned out there's a lot stuff to fix there, so I added it to my own low-prio TODO in case I get bored sometime.

>> - Also, about defaulting to `1h`. Would it recheck all feeds every hour or would it respect recheck time supplied by the feeds themselves? It would be unfortunate if the former. In any case, I suggest setting it to at least `12h` by default.
>
> Honestly, I have no idea. This should be raised on [1], I guess.
>
> Raising to 12hr sounds good to me, I had literally no idea what to put in there by default :)

I looked at the source and it does the wrong thing. IMHO, ideally, `rss2email` should just run as a daemon and handle all timeouts itself since there's no single timeout that works well for all RSS feeds (added to TODO). But given current state of `rss2email` the `12h` is the sanest thing that can be done for now, IMHO.
