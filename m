From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableACME without SSL can result in wrong certificate being served
Date: Fri, 10 Mar 2017 20:16:40 +0000
Message-ID: <23711.c285773608@nixpkgs.nixlore.dev>
In-Reply-To: <23711@nixpkgs.nixlore.dev>
References: <23711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23711#issuecomment-285773608
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is more complicated than I thought; AFAICT, setting enableSSL *disables* HTTP (surprising to me); I was using forceSSL.  Unfortunately, forceSSL may cause issues bootstrapping the initial certificate (at least it seemed to in one case; I'm not positive).

Also, I'm now using letsencrypt for a mail certificate, where it's nice to be able to have the domain just serving the ACME script, and nothing else; there's no reason for that page to use SSL.

So while I still thing this is a bug, the solution is sufficiently complex that I'm not going to propose anything yet.
