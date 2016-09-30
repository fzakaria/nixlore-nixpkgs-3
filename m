From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spellchecking - Hyphenation - Thesaurus
Date: Fri, 30 Sep 2016 07:58:16 +0000
Message-ID: <14430.c250683432@nixpkgs.nixlore.dev>
In-Reply-To: <14430@nixpkgs.nixlore.dev>
References: <14430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14430#issuecomment-250683432
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be worth adding 'share/hunspell' and 'share/myspell' as default to 'environment.pathsToLink'

I did some digging today and found that Firefox doesn't look in XDG directories from what I can tell (I haven't tested), it just ships a default en_US directory. I plan on patching Firefox and LibreOffice soon to look in XDG_CONFIG_DIRS, but I have some notes that might help now.

LibreOffice loads dictionaries like this: https://cgit.freedesktop.org/libreoffice/core/tree/lingucomponent/source/lingutil/lingutil.cxx#n59 Should be simple enough to loop through XDG_DATA_DIRS and add it.

There's also https://cgit.freedesktop.org/libreoffice/core/tree/configure.ac#n4869 which shows how to set the default systemwide directory for dictionaries wihich means a workaround for now may be this adding this to compile flags:

--with-external-dict-dir=/run/current-system/sw/share/hunspell
--with-external-hyph-dir=/run/current-system/sw/share/hyphen
--with-external-thes-dir=/run/current-system/sw/share/mythes

(I didn't try this.)

As for firefox, there's the directory finding code here: https://github.com/mozilla/positron/blob/master/extensions/spellcheck/hunspell/glue/mozHunspell.cpp#L307

It shows that it looks for "dictionaries" in the application directory, and it ships with en_US there. It should be easy to loop through XDG_DATA_DIRS and add some more search code.
