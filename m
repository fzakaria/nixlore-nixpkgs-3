From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xalan-c: executable not added to PATH
Date: Sat, 17 Mar 2018 22:06:35 +0000
Message-ID: <18300.c373956376@nixpkgs.nixlore.dev>
In-Reply-To: <18300@nixpkgs.nixlore.dev>
References: <18300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18300#issuecomment-373956376
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@truh I would suggest adding 

```nix
postInstall = ''
  ln -s $out/usr/bin $out/bin
'';
```

to xalanc expression
