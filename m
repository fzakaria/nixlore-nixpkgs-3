From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: run daemon with dedicated user as default
Date: Thu, 31 Mar 2016 23:27:59 +0000
Message-ID: <14346.c204173418@nixpkgs.nixlore.dev>
In-Reply-To: <14346@nixpkgs.nixlore.dev>
References: <14346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14346#issuecomment-204173418
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, then I'll leave it here for reference.

``` nix
{
preStart = optionalString (cfg.user == defaultUser) ''
  chmod g+rxs ${cfg.dataDir}
  ${pkgs.acl}/bin/setfacl -m d:g::rwx ${cfg.dataDir}
'';
}
```
