From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relaxng error output from xmllint is useless
Date: Sun, 27 Mar 2016 11:35:29 +0000
Message-ID: <4966.c202044882@nixpkgs.nixlore.dev>
In-Reply-To: <4966@nixpkgs.nixlore.dev>
References: <4966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4966#issuecomment-202044882
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I scoured the internet for commands to debug invalid docbook documents. The best I've found is [MSV](https://msv.dev.java.net/), a java tool which we don't have in nixpkgs (yet). In my case it pointed me within a tag or two from the actual problem, and a reliable source [claims](http://docbook.org/tdg51/en/html/ch03.html#ch03-parseerr) that _it generally produces informative error messages_.

@thatdocslady: off the top of your head, do you know a better command/way?

A downside is that I can't see an option to process included files automatically, but one can just run it on the individual files, e.g. 

```
$ msv ${docbook5}/xml/rng/docbook/docbookxi.rng $(find -name '*.xml')
```

If we were to use it somehow in the official manual builds, we should probably separate building and MSV validation, as we shouldn't make nixos (manual) rebuilds depend on JRE.
