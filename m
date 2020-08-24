From: "tviti" <tviti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: init at 6.1.0
Date: Mon, 24 Aug 2020 00:07:36 +0000
Message-ID: <88837.c678843930@nixpkgs.nixlore.dev>
In-Reply-To: <88837@nixpkgs.nixlore.dev>
References: <88837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88837#issuecomment-678843930
X-GitHub-Login: tviti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a case of:
>   2. You used a modern mode module name while running in GMT classic mode.

In v6.0.0, GMT introduced a so called "modern-mode" that turns it into a sort of plotting mini-language, where modern-mode command invocations are supposed to be wrapped into a gmt begin/end block, i.e.:

 gmt begin <options>
     ...
 gmt end

The legacy commands, which can be called outside of a gmt begin/end block, are generally preceded with ps (since they dump postscript to stdout, which you can append to a postscript plot/map w/ a redirection operator), so I think coast is basically not supposed to be used on its own like that (the associated classic-mode command is pscoast).

Lassulus writes:

> hmm, can't figure out how to run it
> I tried: gmt coast -R-90/-70/0/20 -JM6i -B -Gchocolate
> got:
>
> gmt [ERROR]: Shared GMT module not found: coast
>
> ERROR: No module named coast was found.  This could mean one of four cases:
>   1. There actually is no such module; please check your spelling.
>   2. You used a modern mode module name while running in GMT classic mode.
>   3. Module exists in the GMT supplemental library, but the library could not be found.
>   4. Module exists in a GMT custom library, but none was specified via GMT_CUSTOM_LIBS.
> Shared libraries must be in standard system paths or set via environmental parameter LD_LIBRARY_PATH.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
