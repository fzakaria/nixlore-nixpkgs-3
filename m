From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/geoclue2: restructure module made by worldofpeace
Date: Wed, 15 May 2019 22:22:40 +0000
Message-ID: <60681.c492845704@nixpkgs.nixlore.dev>
In-Reply-To: <60681@nixpkgs.nixlore.dev>
References: <60681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60681#issuecomment-492845704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I meant @leotaku, but we also need
```nix
services.geoclue2.appConfig."io.elementary.desktop.agent-geoclue2" = {
  isAllowed = true;
  isSystem = true;
};
```

in the `pantheon.nix` module.
