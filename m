From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Sun, 16 Mar 2014 13:05:39 +0000
Message-ID: <1960.c37756545@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-37756545
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you @edolstra, but there's only one issue. There are plenty
more programmers writing markdown as docbook. People will write
documentation if you change format that they understand. There's also
another problem, a lot of opensource programmers don't like xml-ish
formats. There's also a question, why not (simply) use both, docbook and
markdown, if we can generate for both, i don't see a problem. Inline docs
support is also needed.

On Sun, Mar 16, 2014 at 11:47 AM, Eelco Dolstra notifications@github.comwrote:

> To be honest, I have a dislike for all markdown/wiki-like documentation
> languages. They're superficially attractive, but:
>
>    -
>
>    They tend to break down if you try to do something slightly
>    complicated, like having a list item with multiple paragraphs or a code
>    example in it.
>    -
>
>    You never know which characters have a special meaning in a particular
>    position at a particular time of day. E.g., you write an identifier like
>    _foo_bar_, and suddenly foo becomes italicised - but not bar. But if
>    you write foo_bar_, nothing happens. So it's a minefield: every
>    character I type might end up being interpreted in a way I didn't intend,
>    and my editor won't tell me.
>
> They're "do-what-I-mean" languages, trying to assign semantic meaning
> using ad hoc rules typically implemented by a bunch of regexes. By
> contrast, with DocBook, for all its verbosity, there are never any
> surprises: there are only two special characters, and if you screw them up,
> you'll notice right away. You never have to wonder how you can nest X in Y.
>
> And with good editor support (e.g. nxml-mode in Emacs), the verbosity is
> not much of an issue, since you get tab completion. In fact, Emacs will
> even tell you which elements are allowed in the current context, which is a
> lot nicer to me than Markdown-like languages, where I always have to google
> which particular combination of "indent X spaces and add some magic
> characters" does the trick.
>
> I'm also a bit skeptical about claims that people would suddenly start
> writing documentation if only they didn't have to write <para>. People
> don't write documentation because most people don't like writing
> documentation. We do already have a place where people can easily
> contribute, namely the wiki. Good Wiki articles should probably be added to
> the manual eventually.
>
> Finally, practically speaking, DocBook already gives us what we need:
> HTML, PDF, manpages, etc. The whole toolchain is in place so I'd prefer not
> to mess with it unless there is a really compelling reason. Sure, the HTML
> could look better, but that's a matter of slapping some CSS on it.
>
> ##
>
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1960#issuecomment-37753960
> .
