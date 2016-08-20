From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: add configFile option
Date: Sat, 20 Aug 2016 10:24:00 +0000
Message-ID: <17860.c241191965@nixpkgs.nixlore.dev>
In-Reply-To: <17860@nixpkgs.nixlore.dev>
References: <17860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17860#issuecomment-241191965
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's somewhat unfortunate that we have all this machinery for generating a config which is then thrown away to avoid writing secrets into the store. From a user pov a much more elegant solution is to generate a partial config sans secrets and construct the full config at run-time. But that's much more work behind the scenes ...
