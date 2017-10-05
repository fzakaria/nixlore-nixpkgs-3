From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-5.4.2 eats unterminated line in command output
Date: Thu, 05 Oct 2017 10:53:55 +0000
Message-ID: <30121.c334430662@nixpkgs.nixlore.dev>
In-Reply-To: <30121@nixpkgs.nixlore.dev>
References: <30121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30121#issuecomment-334430662
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/<hash>-coreutils-8.28/bin/echo -e '1\n1'       
1
1
/nix/store/<hash>-coreutils-8.28/bin/echo -ne '1\n11\n111\n1111\na'
1
11
111
1111
```
And in fish it runs OK!
