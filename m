From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add default php.ini
Date: Fri, 29 Apr 2016 01:21:18 +0000
Message-ID: <15018.c215607009@nixpkgs.nixlore.dev>
In-Reply-To: <15018@nixpkgs.nixlore.dev>
References: <15018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15018#issuecomment-215607009
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the old code was just pointing to the `php-recommended.ini` in the package or a custom one. 
But with this PR `php-recommended.ini` is read by default, and the the standard way to to add extra settings would be to put them in `/etc/php.ini`.

One thing possible would be to add a 'phpOptions' option in the `phpfpm` similar to the one in the `httpd` module. 
That way users could add settings to `phpfpm` without contaminating  `/etc/php.ini`.
