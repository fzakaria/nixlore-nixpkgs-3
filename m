From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient: Cannot create file '/var/cache/...'. (Read-only file system)
Date: Sun, 14 Oct 2018 20:08:59 +0000
Message-ID: <48432.c429658179@nixpkgs.nixlore.dev>
In-Reply-To: <48432@nixpkgs.nixlore.dev>
References: <48432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48432#issuecomment-429658179
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because my configFile, didn't specify cache=. The default is /var/cache, whereas the nixos module sets it to /var/lib/ddclient. Access to /var/cache is prevented by DynamicUser= (since it enables ProtectSystem=strict), whereas /var/lib/ddclient is allowed (since it is the home dir of the dynamic user).

I'm updating my file. (And so it seems if using the auto-generated config file, everything should work out of the box.)
