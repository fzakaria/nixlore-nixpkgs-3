From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 15 Jun 2019 04:16:26 +0000
Message-ID: <62175.c502333003@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-502333003
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put together a first draft of multiple site support. Still a few things to be fixed up. Here is an example:
```
services.wordpress = {
  "site1.com" = {
    database.name = "site1";
    virtualHost.adminAddr = "admin@site1.com";
    virtualHost.hostName = "site1.com";
  };
  "site2.com" = {
    database.name = "site2";
    virtualHost.adminAddr = "admin@site2.com";
    virtualHost.hostName = "site2.com";
  };
};
```

Obvious room for improvement: default `virtualHost.hostName` to whatever the site is declared as. I hope to get to this as part of the cleanup over the weekend.
