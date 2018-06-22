From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add imagick + mailparse support
Date: Fri, 22 Jun 2018 12:49:57 +0000
Message-ID: <42363.c399431594@nixpkgs.nixlore.dev>
In-Reply-To: <42363@nixpkgs.nixlore.dev>
References: <42363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42363#issuecomment-399431594
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the `nix-shell -p nox --run "nox-review wip"` command failed, but for an unrelated reason as far as I can tell:

```
/...
[ 83%] Building CXX object hphp/runtime/ext/CMakeFiles/hphp_runtime_ext.dir/domdocument/ext_domdocument.cpp.o
/build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.cpp: In function 'xmlNode* HPHP::php_dom_libxml_hash_iter(xmlHashTable*, int)':
/build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.cpp:1471:43: error: invalid conversion from 'void (*)(void*, void*, xmlChar*) {aka void (*)(void*, void*, unsigned char*)}' to 'xmlHashScanner {aka void (*)(void*, void*, const unsigned char*)}' [-fpermissive]
     xmlHashScan(ht, itemHashScanner, &iter);
                                           ^
In file included from /nix/store/p5bfhdm58hgm7wl1f9sgv25i9b9ifw1i-libxml2-2.9.8-dev/include/libxml2/libxml/parser.h:18:0,
                 from /build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument_includes.h:23,
                 from /build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.h:26,
                 from /build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.cpp:18:
/nix/store/p5bfhdm58hgm7wl1f9sgv25i9b9ifw1i-libxml2-2.9.8-dev/include/libxml2/libxml/hash.h:212:4: note:   initializing argument 2 of 'void xmlHashScan(xmlHashTablePtr, xmlHashScanner, void*)'
    xmlHashScan (xmlHashTablePtr table,
    ^~~~~~~~~~~
/build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.cpp: In function 'xmlNode* HPHP::php_dom_libxml_notation_iter(xmlHashTable*, int)':
/build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.cpp:1484:43: error: invalid conversion from 'void (*)(void*, void*, xmlChar*) {aka void (*)(void*, void*, unsigned char*)}' to 'xmlHashScanner {aka void (*)(void*, void*, const unsigned char*)}' [-fpermissive]
     xmlHashScan(ht, itemHashScanner, &iter);
                                           ^
In file included from /nix/store/p5bfhdm58hgm7wl1f9sgv25i9b9ifw1i-libxml2-2.9.8-dev/include/libxml2/libxml/parser.h:18:0,
                 from /build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument_includes.h:23,
                 from /build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.h:26,
                 from /build/hhvm/hphp/runtime/ext/domdocument/ext_domdocument.cpp:18:
/nix/store/p5bfhdm58hgm7wl1f9sgv25i9b9ifw1i-libxml2-2.9.8-dev/include/libxml2/libxml/hash.h:212:4: note:   initializing argument 2 of 'void xmlHashScan(xmlHashTablePtr, xmlHashScanner, void*)'
    xmlHashScan (xmlHashTablePtr table,
    ^~~~~~~~~~~
make[2]: *** [hphp/runtime/ext/CMakeFiles/hphp_runtime_ext.dir/build.make:648: hphp/runtime/ext/CMakeFiles/hphp_runtime_ext.dir/domdocument/ext_domdocument.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2136: hphp/runtime/ext/CMakeFiles/hphp_runtime_ext.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/cb1nk9gk6varvqn38rjcaf5f21zs8y04-hhvm-3.23.2.drv' failed with exit code 2
error: build of '/nix/store/cb1nk9gk6varvqn38rjcaf5f21zs8y04-hhvm-3.23.2.drv' failed
The invocation of "nix-build -A php70Packages.box -A php70Packages.redis -A php70Packages.mailparse -A qcachegrind -A php72Packages.apcu -A php70Packages.ast -A php72Packages.mailparse -A hhvm -A php71Packages.igbinary -A php56Packages.composer -A php56Packages.igbinary -A php71 -A php71Packages.zmq -A piwik -A php72Packages.ast -A php72Packages.imagick -A php72Packages.box -A php56Packages.xcache -A php70Packages.couchbase -A php -A php71Packages.yaml -A php72Packages.composer -A php70Packages.php-cs-fixer -A kcachegrind -A php70Packages.yaml -A nagios -A matomo -A php56Packages.pcs -A php70Packages.v8 -A php56Packages.redis -A php56Packages.memcache -A php56Packages.yaml -A php56Packages.geoip -A php56Packages.phpcbf -A php72Packages.xdebug -A php72Packages.php-parallel-lint -A php72Packages.couchbase -A php56Packages.box -A arcanist -A php72Packages.v8js -A php70Packages.apcu -A limesurvey -A php72Packages.igbinary -A php56Packages.spidermonkey -A php72Packages.v8 -A php71Packages.phpcbf -A php70Packages.xdebug -A php70Packages.v8js -A php71Packages.couchbase -A php72Packages.phpcbf -A php71Packages.php-cs-fixer -A php71-embed -A php70Packages.igbinary -A php70Packages.pcs -A php72Packages.memcached -A php72Packages.php-cs-fixer -A php72Packages.redis -A php71Packages.phpcs -A php71Packages.composer -A php71Packages.redis -A php56Packages.couchbase -A php56Packages.memcached -A php70Packages.phpcbf -A php71Packages.v8js -A php56Packages.zmq -A php70Packages.imagick -A php72Packages.yaml -A php70Packages.composer -A php71Packages.mailparse -A php71Packages.apcu -A php70Packages.zmq -A php71Packages.imagick -A php72Packages.phpcs -A php56Packages.php-cs-fixer -A php71Packages.xdebug -A php71Packages.ast -A php70Packages.memcached -A php72Packages.pcs -A php56Packages.phpcs -A php70 -A php71Packages.v8 -A php56 -A php72Packages.zmq -A php56Packages.imagick -A php71Packages.box -A php71Packages.memcached -A php56Packages.xdebug -A php71Packages.pcs -A php-embed -A php56Packages.apcu -A php56Packages.php-parallel-lint -A php70Packages.phpcs -A nextcloud-news-updater -A yle-dl -A drush -A wp-cli -A php71Packages.php-parallel-lint -A php70Packages.php-parallel-lint /path/to/my/nixpkgs" failed
```
