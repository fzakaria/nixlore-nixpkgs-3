From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink httpd subservices
Date: Mon, 26 Sep 2016 14:16:21 +0000
Message-ID: <18977.c249581982@nixpkgs.nixlore.dev>
In-Reply-To: <18977@nixpkgs.nixlore.dev>
References: <18977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18977#issuecomment-249581982
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with services.mediawiki is that it makes it hard to support multiple vhosts or even (if we ever implement this) multiple httpd instances. 

Correct, but it also the case for any regular web service in the module system such as gitlab or redmine. Also, this can be solved by putting the service in a container and having the host server acting as a reverse proxy. Using containers is also the only way if 2 subservices need different PHP versions.

> For instance, you can look at services.httpd.virtualHosts."nixos.org".extraSubservices to see what services are running on that vhost. The main problem here is subservices don't interact well with the module system.

The other main problem is that if an user wants to use mediawiki with nginx, he has to implement lot of things including the mediawiki derivation as it is tied to the httpd mediawiki submodule.
