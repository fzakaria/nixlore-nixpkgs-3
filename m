From: "deeky666" <deeky666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages: init php56Packages and php70Packages
Date: Fri, 08 Jan 2016 20:29:35 +0000
Message-ID: <12235.c170114879@nixpkgs.nixlore.dev>
In-Reply-To: <12235@nixpkgs.nixlore.dev>
References: <12235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12235#issuecomment-170114879
X-GitHub-Login: deeky666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I tested every package now and added PHP 7 supporting packages where available. I'm still pretty new to nix language and I wonder if it might be better to separate the file into two individual files for PHP 5 and PHP 7 packages to avoid version checks and not expose unsupported packages. What is the general strategy here?
To sum up the packages:

| Package | PHP 5 | PHP 7 | Remarks |
| --- | --- | --- | --- |
| apcu | apcu40 | apcu51 | Full PHP 7 support |
| imagick | imagick31 | imagick34 | Full PHP 7 support (RC release), imagick34 also compatible with PHP 5 |
| memcache | memcache |  | No PHP 7 support, probably never will (last updated 2013-04-07) |
| memcached | memcached22 | memcachedPhp7 | Unstable PHP 7 support, development branch |
| xdebug | xdebug23 | xdebug24 | Full PHP 7 support (RC release), xdebug24 also compatible with PHP 5 |
| zendopcache | zendopcache |  | PHP 7 support integrated in PHP core (installation during compilation). PHP 5 package now restricted to PHP < 5.5 (integrated into core since PHP 5.5) |
| zmq | zmq11 | zmqPhp7 | Unstable PHP 7 support, development branch |
| xcache | xcache |  | No PHP 7 support, probably never will (one developer, last updated 2014-09-18) |
| pthreads | pthreads20 | pthreads31 | Full PHP 7 support |
| geoip | geoip |  | No PHP 7 support, probably never will (last updated 2014-05-01) |
| redis | redis22 | redisPhp7 | Unstable PHP 7 support, development branch |
| composer | composer | composer | Full PHP 7 support |
| phpcs | phpcs | phpcs | Full PHP 7 support |
