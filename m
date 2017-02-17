From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Fri, 17 Feb 2017 21:50:15 +0000
Message-ID: <19703.c280776151@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-280776151
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested manually configuring the appstore and datadirectory to /var/lib/nextcloud (via directives in config.php) while having the remaining files in /nix/store. This is what happens now:
```
Feb 17 22:45:21 mini2 lighttpd[19015]: (mod_fastcgi.c.2543) FastCGI-stderr: PHP message: PHP Fatal error:  Uncaught Error: Call to a member function getLogger() on null in /nix/store/xbi9jxrpz4g1m7jpa55yhywpzvdml33w-nextcloud-11.0.1/index.php:61
Feb 17 22:45:21 mini2 lighttpd[19015]: (mod_fastcgi.c.2543) FastCGI-stderr: Stack trace:
Feb 17 22:45:21 mini2 lighttpd[19015]: (mod_fastcgi.c.2543) FastCGI-stderr: #0 {main}
Feb 17 22:45:21 mini2 lighttpd[19015]: (mod_fastcgi.c.2543) FastCGI-stderr:   thrown in /nix/store/xbi9jxrpz4g1m7jpa55yhywpzvdml33w-nextcloud-11.0.1/index.php on line 61
Feb 17 22:45:21 mini2 lighttpd[19015]: 127.0.0.1 localhost - [17/Feb/2017:22:45:21 +0100] "GET /nextcloud/index.php HTTP/1.1" 500 0 "http://localhost/nextcloud/" "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/56.0.2924.87 Safari/537.36"

```
And index.php contains
```
try {

	require_once __DIR__ . '/lib/base.php';

	OC::handleRequest();

} catch ...
...
} catch (Error $ex) {
	\OC::$server->getLogger()->logException($ex, array('app' => 'index')); # <--- ERROR HERE
	OC_Response::setStatus(OC_Response::STATUS_INTERNAL_SERVER_ERROR);
	OC_Template::printExceptionErrorPage($ex);
}
```
