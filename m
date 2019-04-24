From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages: add prefix 'php-' to packages
Date: Wed, 24 Apr 2019 05:27:18 +0000
Message-ID: <60099.c486073247@nixpkgs.nixlore.dev>
In-Reply-To: <60099@nixpkgs.nixlore.dev>
References: <60099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60099#issuecomment-486073247
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Thanks :-)

@aanderse Yeah, most packages use buildPecl which adds it, so the file is going to be a mixture... Maybe one could wrap mkDerivation for that file and not call it directly from stdenv all the time and just prepend the pname with "php-", that would make the file more consistent overall :-)
