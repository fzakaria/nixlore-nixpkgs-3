From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-user-spark: 0.3.2.0 -> 0.4.0.4
Date: Tue, 07 Apr 2020 14:52:27 +0000
Message-ID: <78790.c610433546@nixpkgs.nixlore.dev>
In-Reply-To: <78790@nixpkgs.nixlore.dev>
References: <78790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78790#issuecomment-610433546
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR! I think you forgot to update the git revision, shouldn't it be:
```
  src = fetchgit {
    url = "https://github.com/NorfairKing/super-user-spark";
    sha256 = "1gszgh27vngn5qn8grncc95l8bwrllw5xwawzh6ssrn73wa527ks";
    rev = "17e00e60ee93c2edc71388764922c63f6f941367";
  };
```
?

Also, after that update, I get an error:

```
src/SuperUserSpark/OptParse.hs:28:27: error:
    • Couldn't match expected type ‘Options.Applicative.Types.Backtracking’
                  with actual type ‘Bool’
    • In the ‘prefBacktrack’ field of a record
      In the expression:
        ParserPrefs
          {prefMultiSuffix = "", prefDisambiguate = True,
           prefShowHelpOnError = True, prefShowHelpOnEmpty = True,
           prefBacktrack = True, prefColumns = 80}
      In an equation for ‘prefs_’:
          prefs_
            = ParserPrefs
                {prefMultiSuffix = "", prefDisambiguate = True,
                 prefShowHelpOnError = True, prefShowHelpOnEmpty = True,
                 prefBacktrack = True, prefColumns = 80}
   |
28 |         , prefBacktrack = True
   |                           ^^^^

```

I think is because of `optparse-applicative` version
