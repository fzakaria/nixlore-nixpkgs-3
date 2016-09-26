From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink httpd subservices
Date: Mon, 26 Sep 2016 13:29:42 +0000
Message-ID: <18977.c249569512@nixpkgs.nixlore.dev>
In-Reply-To: <18977@nixpkgs.nixlore.dev>
References: <18977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18977#issuecomment-249569512
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/issues/6960.

The problem with `services.mediawiki` is that it makes it hard to support multiple vhosts or even (if we ever implement this) multiple httpd instances. It's also (IMHO) more readable to have web services underneath the web server. For instance, you can look at `services.httpd.virtualHosts."nixos.org".extraSubservices` to see what services are running on that vhost. The main problem here is subservices don't interact well with the module system.
