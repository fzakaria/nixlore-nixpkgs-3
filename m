From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locate: `/var/cache/locatedb': No such file or directory
Date: Mon, 31 Jul 2017 05:36:37 +0000
Message-ID: <17397.c318972461@nixpkgs.nixlore.dev>
In-Reply-To: <17397@nixpkgs.nixlore.dev>
References: <17397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17397#issuecomment-318972461
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible solution could be to wrap updatedb like it is done in pkgs/development/libraries/accountsservice/default.nix
```
preFixup = ''
    wrapProgram "$out/bin/updatedb" \
      --run "${coreutils}/bin/mkdir -p /var/cache"
'';
```
