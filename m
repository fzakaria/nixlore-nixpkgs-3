From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Wed, 27 Dec 2017 17:28:26 +0000
Message-ID: <33089.c354147046@nixpkgs.nixlore.dev>
In-Reply-To: <33089@nixpkgs.nixlore.dev>
References: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089#issuecomment-354147046
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about @pbogdan's other workaround:
> 
> ```
>   scalendar = markBroken (super.scalendar.override { SCalendar = null; });
>   SCalendar = markBroken (super.SCalendar.override { scalendar = null; });
>  ```

@grahamc, yes, this is a much better; I'd be happy with that solution.

> If you think we shouldn't be checking even broken packages to properly eval, we could talk about it?

I do think it's odd to check the status of a package that's been explicitly marked as broken and I cannot easily think of a use-case for that. What kind of issue would the bot detect due to this check that would otherwise go unnoticed?
