From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] ttrss service does not start
Date: Mon, 08 Jul 2019 18:23:10 +0000
Message-ID: <64312.c509337688@nixpkgs.nixlore.dev>
In-Reply-To: <64312@nixpkgs.nixlore.dev>
References: <64312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64312#issuecomment-509337688
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see it for yourself here: http://ttrss.beyermatthi.as/

Code:

```
{ pkgs, lib, config, ... }:

{
  services.tt-rss = {
    enable    = true;
    database = {
      type = "pgsql";
      host = "127.0.0.1";
      name = "tt_rss"; # default
      user = "tt_rss"; # default
      password = "somepassword";
      port = 5432; # default for postgresql
    };

    auth = {
      autoCreate = false;
      autoLogin = false;
    };

    registration = {
      enable = false;
    };

    email = {
      server        = "localhost:25";
      login         = "ttrss";
      password      = "someotherpassword";
      security      = "tls";
      fromName      = "ttrss-service";
      fromAddress   = "ttrss-service@beyermatthi.as";
      digestSubject = "[tt-rss] New headlines for last 24 hours"; # default
    };

    sessionCookieLifetime = 86400; # default
    selfUrlPath           = "https://ttrss.beyermatthi.as";
    forceArticlePurge     = 180;
    logDestination        = "sql"; # default
    virtualHost           = "ttrss.beyermatthi.as";
  };
}


```
