From: "aristaeus" <aristaeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sat, 07 Dec 2019 06:56:33 +0000
Message-ID: <73959.c562821919@nixpkgs.nixlore.dev>
In-Reply-To: <73959@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#issuecomment-562821919
X-GitHub-Login: aristaeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.awstats = {
  enable = true;
  configs."foobar.com" = {
    logFile = "/path/to/logs/access.log";
    webService = {
      enable = true;
      hostname = "awstats.foobar.com";
      urlPrefix = "/stats";
    };
  };
  updateAt = "minutely";
};
```
