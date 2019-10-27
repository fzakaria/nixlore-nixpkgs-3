From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH substituter with nologin as shell should not result in serialized integer error
Date: Sun, 27 Oct 2019 00:00:25 +0000
Message-ID: <37287.c546649562@nixpkgs.nixlore.dev>
In-Reply-To: <37287@nixpkgs.nixlore.dev>
References: <37287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37287#issuecomment-546649562
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just stumbled into this too. I figured 
```nix
user.users.builder = {
  isNormalUser = false;
  openssh.authorizedKeys.keys = [ builderSshKey ];
};
```
should be enough on the server part, but alas.
