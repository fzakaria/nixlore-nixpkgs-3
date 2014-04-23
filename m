From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MediaWiki fails to initialize the database
Date: Wed, 23 Apr 2014 21:19:51 +0000
Message-ID: <2366.c41216229@nixpkgs.nixlore.dev>
In-Reply-To: <2366@nixpkgs.nixlore.dev>
References: <2366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2366#issuecomment-41216229
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, adding the following to the services.postgresql configuration fixes it:

```
    authentication = mkOverride 10 ''
      local mediawiki all ident map=mwusers
      local all all ident
    '';
    identMap = ''
      mwusers root mediawiki
      mwusers wwwrun mediawiki
    '';
```
