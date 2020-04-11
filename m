From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Sat, 11 Apr 2020 21:54:39 +0000
Message-ID: <84955.c612521186@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-612521186
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try:

```
systemd.services.someservice.serviceConfig.StartLimitInterval = pkgs.lib.mkForce null;
```
