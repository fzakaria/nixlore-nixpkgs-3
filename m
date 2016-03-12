From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers with extraModules in host
Date: Sat, 12 Mar 2016 10:50:41 +0000
Message-ID: <13852.c195714270@nixpkgs.nixlore.dev>
In-Reply-To: <13852@nixpkgs.nixlore.dev>
References: <13852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13852#issuecomment-195714270
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka , i mix declarative and imperative. At first, i did imperative and it has IPv4 when i do 

> show-ip

. But, i cannot connect to the internet, because my "imperative" way does not recognize my ethernet card. 

That's when i remember that i added extraModules to my host configuration.nix. So, I added these extraModules to the containers via "declarative" way, and suddenly, the IPv4 is missing and produce the above error even when i did not put the localAddress and hostAddress in my host configuration.nix.

So, now the IPv4 is missing because i added the extraModules in declarative way via my host configuration.nix
