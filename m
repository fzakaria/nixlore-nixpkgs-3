From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4
Date: Wed, 06 Nov 2019 12:57:27 +0000
Message-ID: <72780.c550297649@nixpkgs.nixlore.dev>
In-Reply-To: <72780@nixpkgs.nixlore.dev>
References: <72780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72780#issuecomment-550297649
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it running
```
PHP 7.4.0RC5 (cli) (built: Oct 29 2019 08:49:34) ( ZTS )
Copyright (c) The PHP Group
Zend Engine v3.4.0-dev, Copyright (c) Zend Technologies
```

```
php73.overrideAttrs (old: rec {
    version = "7.4.0RC5";
    buildInputs = old.buildInputs ++ [ super.oniguruma super.mysql57 ];
    src = super.fetchurl rec {
      url = "https://downloads.php.net/~derick/php-7.4.0RC5.tar.bz2";
      sha256 = "1p9p801ychz46dznx57jr07gyqq2v3lx0990h3n9pak8hba2gw0h";
    };

    preConfigure = ''
        # Don't record the configure flags since this causes unnecessary
        # runtime dependencies
        for i in main/build-defs.h.in scripts/php-config.in; do
          substituteInPlace $i \
            --replace '@CONFIGURE_COMMAND@' '(omitted)' \
            --replace '@CONFIGURE_OPTIONS@' "" \
            --replace '@PHP_LDFLAGS@' ""
        done
        #[[ -z "$libxml2" ]] || addToSearchPath PATH $libxml2/bin
        export EXTENSION_DIR=$out/lib/php/extensions
        configureFlags+=(--with-config-file-path=$out/etc \
          --includedir=$dev/include)
 cp main/php_version.h main/php_version_copy.h 
  ./buildconf --force
      '';

preBuild = "cp main/php_version_copy.h main/php_version.h";
  })
```

Copying php_version.h before configure and moving it back after configure.
Created also bug ticket https://bugs.php.net/bug.php?id=78788 its weird.
