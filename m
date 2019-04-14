From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm: rc8->rc15
Date: Sun, 14 Apr 2019 19:37:03 +0000
Message-ID: <59371.c483048051@nixpkgs.nixlore.dev>
In-Reply-To: <59371@nixpkgs.nixlore.dev>
References: <59371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59371#issuecomment-483048051
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've changed the license and the review from @volth, still a good reason to look over this again. I've simplified the install process. There was a folder with a super long name starting with graalvm sitting in mxbuild directory that has the directory setup all correct, plus it includes all the binaries (native-image, lli, js etc). I made an attempt to add fastr, truffleruby and pythongraal polyglots, but for now only succeded with python. Trying to compile fastr is out of my league, as it's using java via truffle-ffi to make a sharedlibfile (this case libR.so) and run it. I've run out of time trying to solve it, maybe truffleruby is easier, but I really need to do other stuff for the next 1 1/2 week. I'll paste here below the commands that I didn't include in this derivation, but were needed to get the build process further. (probably a memo to my future self, but please anyone reading this, have a go at this)

```
    # # TRUFFLERUBY # #
    # patch truffleruby home-dir path
    substituteInPlace ${out}/truffleruby/src/processor/java/org/truffleruby/processor/BuildInformationProcessor.java \
      --replace "trufflerubyHome = findHome();" "trufflerubyHome = new File(\"${out}/truffleruby\");"

    # patch shebangs in truffleruby
    chmod +x ${out}/truffleruby/bin/*
    chmod +x ${out}/truffleruby/tool/{*.rb,*.sh}
    patchShebangs ${out}/truffleruby/bin/
    patchShebangs ${out}/truffleruby/tool/

    # # FASTR # #
    # patch some buggy path in fastr
    substituteInPlace ${out}/fastr/com.oracle.truffle.r.parser.processor/src/com/oracle/truffle/r/parser/processor/GenerateRParserProcessor.java \
      --replace 'join(parserSrcDir, "R.g").getAbsolutePath()' \
                "\"${out}/fastr/com.oracle.truffle.r.parser/src/com/oracle/truffle/r/parser/R.g\""

    # copy R over to the fastr libdownloads
    mkdir -p ${out}/fastr/libdownloads
    cp ${R} ${out}/fastr/libdownloads/R-3.5.1.tar.gz

    # BUG: https://github.com/oracle/fastr/issues/69
    substituteInPlace ${out}/fastr/com.oracle.truffle.r.parser/src/com/oracle/truffle/r/parser/R.g \
      --replace "'α'..'ω'|'Α'..'Ω'|" ""

    # Let's make the R compilation print the stdout/stderr and patch R sources with same patch as the R derivation
    substituteInPlace ${out}/fastr/com.oracle.truffle.r.native/gnur/Makefile.gnur \
      --replace "> gnur_configure.log 2>&1" "" \
      --replace "> gnur_make.log 2>&1" ""
  
    substituteInPlace ${out}/fastr/com.oracle.truffle.r.native/gnur/Makefile.libs \
      --replace "mx -p" "PKG_LDFLAGS_OVERRIDE='-L${pcre.out}/lib -L${gfortran.cc.lib}/lib -L${zlib}/lib' mx-internal -p" \

    substituteInPlace ${out}/fastr/mx.fastr/mx_copylib.py \
      --replace "not os.path.exists(os.path.join(target_dir, f))" \
                "not os.path.exists(os.path.join(target_dir, f)) and not target.endswith('libgcc_s.so')"

    # make R.sh use mx-internal and patch its shebangs
    substituteInPlace ${out}/fastr/com.oracle.truffle.r.native/run/R.sh \
      --replace '$mx' 'mx-internal'
    chmod +x ${out}/fastr/com.oracle.truffle.r.native/run/R.sh
    patchShebangs ${out}/fastr/com.oracle.truffle.r.native/run
```
