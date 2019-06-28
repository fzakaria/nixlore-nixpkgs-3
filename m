From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] phpfpm: do not run anything as root
Date: Fri, 28 Jun 2019 20:03:54 +0000
Message-ID: <63156.c506860539@nixpkgs.nixlore.dev>
In-Reply-To: <63156@nixpkgs.nixlore.dev>
References: <63156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63156#issuecomment-506860539
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse cheked with `RuntimeDirectory = "phpfpm";` and runnig two php-fpm service. Found this error on the second service:

```
php-fpm[712]: [ERROR] unable to bind listening socket for address '/run/phpfpm/php72.sock': Permission denied (13)
php-fpm[712]: [ERROR] FPM initialization failed
php-fpm[712]: [ERROR] unable to bind listening socket for address '/run/phpfpm/php72.sock': Permission denied (13)
php-fpm[712]: [ERROR] FPM initialization failed
```
Full access is granted to the first user.
