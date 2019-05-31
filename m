From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 09:52:17 +0000
Message-ID: <62153.c497650801@nixpkgs.nixlore.dev>
In-Reply-To: <62153@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#issuecomment-497650801
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > a. avahi upstream provides a systemd unit file - we don't need our own service def (except for the activation)
> 
> As I am not quite sure what you meant, could you maybe elaborate on why we don't need our own service definition?

We can get the unit files from upstream avahi by doing this:
```
systemd.packages = with pkgs; [ avahi ];
```

And then simply override the bits that we want to change and leave the rest as-is.

> Maybe you thought of a reason to keep the static uid?

The problem is that the uid could (would) be something else on another system which isn't great. We either want to keep it the same across the board (hence the ids.nix) or ideally use ```DynamicUser = true;``` if supported to have systemd handle it for us.
