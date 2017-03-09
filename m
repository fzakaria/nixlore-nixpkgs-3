From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice fails to build
Date: Thu, 09 Mar 2017 11:28:01 +0000
Message-ID: <23662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23662
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description
Libreoffice can't be built, tested on two machines (Laptop and Desktop)
The error is:
```
In file included from /tmp/nix-build-libreoffice-5.2.5.1.drv-0/libreoffice-5.2.5.1/i18npool/source/breakiterator/breakiterator_unicode.cxx:27:0:
/nix/store/ajlnqc90b5k6263pgjv7kxz6ng9z2wn1-icu4c-58.2-dev/include/unicode/rbbi.h: In member function 'void com::sun::star::i18n::OOoRuleBasedBreakIterator::publicSetBreakType(int32_t)':
/nix/store/ajlnqc90b5k6263pgjv7kxz6ng9z2wn1-icu4c-58.2-dev/include/unicode/rbbi.h:657:10: error: 'void icu_58::RuleBasedBreakIterator::setBreakType(int32_t)' is private
     void setBreakType(int32_t type);
          ^
/tmp/nix-build-libreoffice-5.2.5.1.drv-0/libreoffice-5.2.5.1/i18npool/source/breakiterator/breakiterator_unicode.cxx:68:13: error: within this context
             setBreakType(type);
             ^
In file included from /tmp/nix-build-libreoffice-5.2.5.1.drv-0/libreoffice-5.2.5.1/i18npool/source/breakiterator/breakiterator_unicode.cxx:27:0:
/nix/store/ajlnqc90b5k6263pgjv7kxz6ng9z2wn1-icu4c-58.2-dev/include/unicode/rbbi.h:657:10: error: 'void icu_58::RuleBasedBreakIterator::setBreakType(int32_t)' is private
     void setBreakType(int32_t type);
          ^
/tmp/nix-build-libreoffice-5.2.5.1.drv-0/libreoffice-5.2.5.1/i18npool/source/breakiterator/breakiterator_unicode.cxx:68:30: error: within this context
             setBreakType(type);
                              ^
make[1]: *** [/tmp/nix-build-libreoffice-5.2.5.1.drv-0/libreoffice-5.2.5.1/solenv/gbuild/LinkTarget.mk:191: /tmp/nix-build-libreoffice-5.2.5.1.drv-0/libreoffice-5.2.5.1/workdir/CxxObject/i18npool/source/breakiterator/breakiterator_unicode.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:260: build] Error 2
builder for ‘/nix/store/0s8k8k4shwk0bn3q5fszd16g634fp0wk-libreoffice-5.2.5.1.drv’ failed with exit code 2
```


### Steps to reproduce
`git pull upstream; nixos-rebuild boot -I $MyNixPath`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23662
