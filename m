From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add locations option to virtualHosts
Date: Sat, 28 Dec 2019 18:53:49 +0000
Message-ID: <76583.c569442356@nixpkgs.nixlore.dev>
In-Reply-To: <76583@nixpkgs.nixlore.dev>
References: <76583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76583#issuecomment-569442356
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I've looked through `nginx` documentation and understand what it is doing more specifically now. The approaches taken by the two web servers are fundamentally different it appears. With `httpd` you should never manage permissions with `Location` directives, only `Directory` directives. Not all `Directory` directives have one-to-one virtual mappings, so this doesn't quite line up with only a `locations` option.

A quick example of where generating both `Directory` and `Location` directives from a single `virtualHosts.<name>.locations` option would fall short:
```
DocumentRoot /var/www
<Directory /var/www>
  Require valid-user
</Directory>
```
With `httpd` you want to be able to specify real file level paths without having to specify a virtual mapping and this is why I continue to think that a `directories` option is appropriate. I guess the question becomes: is there a better way to implement a `directories` option than I have, that doesn't depend on `unsafeDiscardStringContext` :thinking:

As always, feedback is greatly appreciated. Thanks!
