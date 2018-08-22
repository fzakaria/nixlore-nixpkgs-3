From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Wed, 22 Aug 2018 14:13:04 +0000
Message-ID: <44994.c415046200@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-415046200
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I gave this a try, configured nginx to only serve nextcloud on `localhost:8080`, with a traefik in front listening on ports 80 and 443.

Was able to get some nextcloud web interface, it however complains about "access through untrusted domain". According to [nextclouds forum](https://help.nextcloud.com/t/adding-a-new-trusted-domain/26), trusted domains are something that can be set from configuration.

Would it make sense to expose that as an option too, defaulting to 
```
[ options.services.nextcloud.hostName ]
```
if unset?
