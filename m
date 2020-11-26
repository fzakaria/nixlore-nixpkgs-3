From: "sid-cypher" <sid-cypher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add mirror for Flash Player plugin files
Date: Thu, 26 Nov 2020 15:36:41 +0000
Message-ID: <59276.c734364767@nixpkgs.nixlore.dev>
In-Reply-To: <59276@nixpkgs.nixlore.dev>
References: <59276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59276#issuecomment-734364767
X-GitHub-Login: sid-cypher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is very good to know. The kill switch was probably added in the February 2020 release, together with the EnableAllowList setting.

According to the Adobe Flash Player 32.0 Administration Guide (August 20, 2020) the player will read /etc/adobe/mms.cfg configuration file with following relevant settings:
`EOLUninstallDisable=1`
`AllowListRootMovieOnly=1`
`EnableAllowList=1`
`AllowListUrlPattern = <scheme> ://<host>:<port>/<path>`
`  <scheme> = '*' | 'http' | 'https' `
`  <host> = <any char except '.' and '*'> `
`  <port> (optional) = '*' | <any valid port number> `
`  <path> = '/' <any chars>`
NOTE: The wildcard must be followed by at least two labels, so `http://*/` is not valid, nor is `http://*.com/`.
NOTE: `http:*`, `https:*` and `*:*` are not permitted as they are overly general.
