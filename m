From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Speed up parsing @args.rsp compiler arguments
Date: Wed, 14 Jun 2017 18:42:22 +0000
Message-ID: <26554.c308522339@nixpkgs.nixlore.dev>
In-Reply-To: <26554@nixpkgs.nixlore.dev>
References: <26554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26554#issuecomment-308522339
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I straced the failing command, abbreviated output below:

- strace - https://gist.github.com/pbogdan/f87860a722c88fefb5ef91f02f1f96a5
- generated rsp file - https://gist.github.com/pbogdan/30a17e3e415fe99d2803433bc4a1d97e

My current reading of what's happening is:

1. GHC gets invoked with `"inplace/bin/ghc-stage1" ... -optc-DProjectVersion=\"7.10.3\" ...` meaning `ProjectVersion`  macro should evaluate to  `"7.10.3"` with the quotes included (https://stackoverflow.com/questions/26213071/change-a-string-macro-at-compilation-time)
2. This gets translated to ["-DProjectVersion=\\"7.10.3\\""](https://gist.github.com/pbogdan/30a17e3e415fe99d2803433bc4a1d97e#file-build-failure-rsp-L29) within the generated rsp file.
3. `utils.sh` translates that entry into `-DProjectVersion="7.10.3"` (note lack of escaped quotes).
4. As `RtsUtils.c` uses `ProjectVersion` as a string so it must contain the quotes:

    ```
    static void mkRtsInfoPair(char *key, char *val) {
        /* XXX should check for "s, \s etc in key and val */
        printf(" ,(\"%s\", \"%s\")\n", key, val);
    }
    ....
    void printRtsInfo(void) {
        ...
        mkRtsInfoPair("GHC version",             ProjectVersion);
    ```

    so the compilation fails.
