From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sysdig does not work
Date: Sat, 02 Apr 2016 16:05:54 +0000
Message-ID: <14359.c204745721@nixpkgs.nixlore.dev>
In-Reply-To: <14359@nixpkgs.nixlore.dev>
References: <14359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14359#issuecomment-204745721
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I found the required config.  Add this to your `configuration.nix`

```
boot.extraModulePackages = [ pkgs.linuxPackages.sysdig ];
```
