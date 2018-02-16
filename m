From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R help.start() fails with 'invalid browser name, check options("browser").'
Date: Fri, 16 Feb 2018 18:34:48 +0000
Message-ID: <34748.c366320760@nixpkgs.nixlore.dev>
In-Reply-To: <34748@nixpkgs.nixlore.dev>
References: <34748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34748#issuecomment-366320760
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their [bugtracker](https://bugs.r-project.org/bugzilla3/) is closed to outside submissions.  I sent the following message to their [mailing list](https://stat.ethz.ch/mailman/listinfo/r-devel), but it hasn't shown up yet.
```
         As a brand new R user, I recently tried following the instructions at https://cran.r-project.org/doc/manuals/r-release/R-intro.html#Getting-help for how to get help.  I tried running help.start() and it failed with:

> help.start()
Error in help.start() : invalid browser name, check options("browser").
> options("browser")
$browser
[1] ""

        The output of 'options("browser")' looked very cryptic to me, so I tried the only thing I'd seen so far in the manual, which was:

> options("browser") <- "firefox"
Error in options("browser") <- "firefox" :
  target of assignment expands to non-language object

        For anyone even passably familiar with R, I'm sure that my mistake would be obvious, but getting from the above to the necessary invocation:

> options(browser="firefox")
> options("browser")
$browser
[1] "firefox"
> help.start()
starting httpd help server ... done
If the browser launched by 'firefox' is already running, it is *not*
    restarted, and you must switch to its window.
Otherwise, be patient ...

        ... was only accomplished by filing a misdirected bug report against my OS packager[1].

        The suggestion from the maintainer there, which seems like a good one to me, is to default to options(browser="xdg-open") on linux.

        A further suggestion is to replace the text 'invalid browser name, check options("browser")' with something like 'invalid browser name, use options(browser="firefox") to fix'.

        I'm not subscribed to the list, so if you need more info, please CC me on reply.
```
