From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why isn't Intellij community edition build from source?
Date: Tue, 19 Sep 2023 21:09:53 +0000
Message-ID: <26866.c1726469690@nixpkgs.nixlore.dev>
In-Reply-To: <26866@nixpkgs.nixlore.dev>
References: <26866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26866#issuecomment-1726469690
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ive looked into this some more, turns out they have their own build system (JPS), but also use others in various places (ant, gradle, maven). As far as I can tell, JPS is exclusive to jetbrains and has no documentation, or at least none that I can find. They do include a bootstrap utility, but it downloads classes via maven that are part of the source tree, which means we have three options: using the downloaded classes (kinda defeats the point of building from source), making a JPS builder that doesn't have this problem (a lot of effort) or using past versions to build our way up to the current one (hacky, also a lot of work)
