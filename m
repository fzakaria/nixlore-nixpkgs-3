From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink httpd subservices
Date: Thu, 29 Sep 2016 01:24:12 +0000
Message-ID: <18977.c250346832@nixpkgs.nixlore.dev>
In-Reply-To: <18977@nixpkgs.nixlore.dev>
References: <18977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18977#issuecomment-250346832
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes: Upgrading the webapps as they are is an absolute bear, and very difficult to test if they work. The php-fpm mechanism described by @fpletz sounds great. Automatigic configuration of redirects and what-not seems like a good second step, but one we can safely skip for now. The current mechanism is very difficult to configure and understand, I think. I think using containers per application is way overboard as it really cuts down on your hosting capacity for little gain. Apache can support multiple PHP versions at once using .htaccess and per-vhost configuration, IIRC.

Also: color me interested in this issue. :)
