From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Mon, 29 Sep 2014 17:43:07 +0000
Message-ID: <4299.c57199117@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57199117
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, may be there is sence in using dash as the sh interpreter, so during fixup phase shebang with /bin/sh is rewrited to dash.
The problem I see here is that some scripts, that are using bash-specific expressions can have /bin/sh shebang, but on the other way it is good to sanitize such scripts. And also I hear Debian or Ubuntu or both is using /bin/sh linked to dash.
For example, dhcpcd hooks now are using /bin/sh and is rewrited to /nix/store/...-bash-.../bin/sh. Which makes them vulnerable. At leash now. May be tomorrow they will find something in dash too. :)
