From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/powerdns: Use upstream systemd service file
Date: Thu, 28 Nov 2019 20:49:45 +0000
Message-ID: <74525.c559600830@nixpkgs.nixlore.dev>
In-Reply-To: <74525@nixpkgs.nixlore.dev>
References: <74525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74525#issuecomment-559600830
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj Because nixos modules are written by hand.

Yes, but I think you can use units installed by a package. If I remember correctly syncthing does it.

EDIT:

Looking at these [commits](https://github.com/NixOS/nixpkgs/search?q=upstream+unit&type=Commits) it seems all you only have to do is:

```
systemd.packages = [ cfg.package ]
```

provided the package exports a unit file.
