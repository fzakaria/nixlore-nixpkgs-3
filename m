From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Thu, 15 Nov 2018 14:45:35 +0000
Message-ID: <49228.c439064202@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-439064202
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jan Malakhovski <notifications@github.com> writes:
>>> -  system-sendmail = callPackage ../servers/mail/system-sendmail { };
>>> +  system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
>>
>> `system-sendmail` will be a dependency of `mdadm` (once
>> https://github.com/NixOS/nixpkgs/pull/49229 will be merged), and it's a
>> script that's literally just writing a file, so I'm not sure it really
>> deserves being `lowPrio`.
>
> `lowPrio` AFAIU lowers the priority for `buildEnv` and such, i.e. with `lowPrio` it should not override other `sendmail`s if you install several of them into `systemPackages`, which seems like a good idea to me.

Oh indeed I'm stupid, was thinking that was for lowering the priority of
the hydra job… which would make no sense. And say I once knew it :( too
many things.

Fixed :)

>> Also, from `rg sendmail pkgs`, there seem to be quite a few packages
>> that would benefit from using it instead of hardcoding postfix's
>> security wrapper path… I guess no one ever tried to use them with a
>> decent smtpd that doesn't rely on setuid when it doesn't need to :p
>
> Yes, I agree, I also grepped over `nixos` folder and got a bit discouraged by the amount of `sendmail` hackery there. Looking at the first few I wanted to propose to fix them too, but then it turned out there's a lot stuff to fix there, so I added it to my own low-prio TODO in case I get bored sometime.

Yeah, overall I'm thinking `system-sendmail` will be a good “factored”
hackery to at least make everything agree on the behavior. The issue
overall is that some packages need to depend on `sendmail`, and
`sendmail` is by essence impure, as it depends on the mailer
installed. NixOS could handle this better, but Nixpkgs in itself can't.

And as it can even be provided by things that relay to external mail
servers (eg. `msmtp`), we can't even just rely on a `sendmail` that
pipes the mail to `localhost:25`.

Maybe some hacks could be done with `/nix/var/run/sendmail-pipe` or
similar stuff, but…  let's say I'm not sure it'd actually be helpful.

>>> - Also, about defaulting to `1h`. Would it recheck all feeds every hour or would it respect recheck time supplied by the feeds themselves? It would be unfortunate if the former. In any case, I suggest setting it to at least `12h` by default.
>>
>> Honestly, I have no idea. This should be raised on [1], I guess.
>>
>> Raising to 12hr sounds good to me, I had literally no idea what to put in there by default :)
>
> I looked at the source and it does the wrong thing. IMHO, ideally, `rss2email` should just run as a daemon and handle all timeouts itself since there's no single timeout that works well for all RSS feeds (added to TODO). But given current state of `rss2email` the `12h` is the sanest thing that can be done for now, IMHO.

At that point I'd guess you'd maybe do it better by just writing a
`rss2email` daemon from scratch, I'm not sure you could re-use lots of
current `rss2email` apart from its RSS-parsing library and its
mail-sending library?

Anyway, this is getting kind of off-topic :)

I think all the concerns are now solved, and there appear not to be
merge conflicts currently.
