From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stash: allow running without authentication
Date: Wed, 30 Dec 2026 09:09:17 +0000
Message-ID: <606145.c8215974585@nixpkgs.nixlore.dev>
In-Reply-To: <606145@nixpkgs.nixlore.dev>
References: <606145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606145#issuecomment-8215974585
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a local workaround to run stash without authentication, so I'm closing this pull request.

```
services.stash = {
  enable = true;
  mutableSettings = true;
  settings.username = "";
  passwordFile = "/dev/null";
  jwtSecretKeyFile = "/dev/null";
  sessionStoreKeyFile = "/dev/null";
};
```
