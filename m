From: "the-pleb" <the-pleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steamcmd Curl requests to web.archive.org are now blocked
Date: Fri, 01 Jan 2027 21:40:08 +0000
Message-ID: <610250.c8291573785@nixpkgs.nixlore.dev>
In-Reply-To: <610250@nixpkgs.nixlore.dev>
References: <610250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610250#issuecomment-8291573785
X-GitHub-Login: the-pleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we were to replace the default user agent with a new one that doesn't contain "curl" the download seems to work.

Fails:
`curl --fail --location --user-agent "curl" -o steamcmd_linux.tar.gz https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz`

Works: 
`curl --fail --location --user-agent "cu_rl" -o steamcmd_linux.tar.gz "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz"`

`curl --fail --location --user-agent "nixos/xxx" -o steamcmd_linux.tar.gz "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz"`

As far as i can see from the git history,  the reason for using archive.org in the first place was the ability to download a package as it was published back then with the same hash. Valves official download only offers the newest version, though it stayed the same over the past years.
