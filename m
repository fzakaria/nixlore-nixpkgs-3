From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: add an option to install the C source
Date: Tue, 27 Sep 2016 10:30:27 +0000
Message-ID: <18985.c249827408@nixpkgs.nixlore.dev>
In-Reply-To: <18985@nixpkgs.nixlore.dev>
References: <18985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18985#issuecomment-249827408
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou What is the advantage of putting the C source in a separate output? The elisp source is in `out`.

Suppose we want to put the C source in the output `csrc`. How do we nicely integrate things in `site-start.el`? I don't think the builder script can know if we are installing `emacs` or `emacs.csrc`. It needs to build both as the steps are intertwined. Therefore, we cannot conditionally set `find-function-C-source-directory`. So we would always have to set a reference from `emacs` to `emacs.csrc`that could be invalidated by GC.

@binarin I don't understand the need to rebuild you mention. With this PR, when you install emacs, you automatically install the matching C source. Same as with the gzipped elisp source. As a side note, I looked into gzipping the C source but `help-C-file-name` relies on the file name ending in `.c`.

@binarin The full documentation for `source-directory` does mention that the data might not still be there:

```
Directory in which Emacs sources were found when Emacs was built.
You cannot count on them to still be there!
```

There is no need to set this variable to something "better" for setting `find-function-C-source-directory`; it is only used as a default value.
