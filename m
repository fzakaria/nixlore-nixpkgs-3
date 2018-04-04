From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Wed, 04 Apr 2018 21:02:55 +0000
Message-ID: <37784.c378744268@nixpkgs.nixlore.dev>
In-Reply-To: <37784@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#issuecomment-378744268
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I think I managed to address all your concerns but one: I tried to get wordfreq's tests going by switching to `fetchFromGitHub` and triggering nose tests like you instructed me to do for `hdbscan`. However the tests fail:

    OSError: Couldn't find the MeCab dictionary named 'mecab-ko-dic'.
    You should download or use your system's package manager to install
    the 'mecab-ko-dic' package.

    We looked in the following locations:
        /homeless-shelter/.local/lib/mecab/dic/mecab-ko-dic
        /homeless-shelter/.local/lib/mecab/dic/ko-dic
        /var/lib/mecab/dic/mecab-ko-dic
        /var/lib/mecab/dic/ko-dic
        /var/local/lib/mecab/dic/mecab-ko-dic
        /var/local/lib/mecab/dic/ko-dic
        /usr/lib/mecab/dic/mecab-ko-dic
        /usr/lib/mecab/dic/ko-dic
        /usr/local/lib/mecab/dic/mecab-ko-dic
        /usr/local/lib/mecab/dic/ko-dic

    Name                        Stmts   Miss  Cover
    -----------------------------------------------
    wordfreq/__init__.py          116     11    91%
    wordfreq/language_info.py      32      0   100%
    wordfreq/mecab.py              33      9    73%
    wordfreq/preprocess.py         35      0   100%
    wordfreq/tokens.py             50      7    86%
    wordfreq/transliterate.py       9      1    89%
    -----------------------------------------------
    TOTAL                         275     28    90%
    ----------------------------------------------------------------------
    Ran 31 tests in 5.301s

[The first hit on Google](https://bitbucket.org/eunjeon/mecab-ko-dic) is all in Korean, which makes sense for a Korean dictionary package. I guess since `wordfreq` looks for this inside `mecab`'s install directory, I guess it may be some sort of plugin or extension to the main package, but I am uncertain. 

I am not sure how to proceed at the moment, perhaps you have an idea?
