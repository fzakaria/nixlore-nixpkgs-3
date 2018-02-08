From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R help.start() fails with 'invalid browser name, check options("browser").'
Date: Thu, 08 Feb 2018 20:15:52 +0000
Message-ID: <34748.c364234995@nixpkgs.nixlore.dev>
In-Reply-To: <34748@nixpkgs.nixlore.dev>
References: <34748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34748#issuecomment-364234995
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error message pretty much says it all:

> Error in help.start() : invalid browser name, check options("browser").

So you might want to run `options(browser="firefox")` to set that value appropriately for your system. Personally, I use the following `~/.Rprofile` file:

~~~
.First <- function() {
    options(repos=structure(c(CRAN="http://cran.rstudio.com/")))
    options(browser="firefox")
    options(pdfviewer="evince")
    options(width=250)
    options(defaultPackages=c(getOption("defaultPackages"), "data.table"))
}
~~~
