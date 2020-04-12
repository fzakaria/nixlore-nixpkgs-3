From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I undefine a systemd option
Date: Sun, 12 Apr 2020 07:33:04 +0000
Message-ID: <84955.c612576371@nixpkgs.nixlore.dev>
In-Reply-To: <84955@nixpkgs.nixlore.dev>
References: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955#issuecomment-612576371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then in that case you may need to refer to `systemd.unit(5)` where that directive is documented - it says the default value is `0`. So maybe:

```
systemd.services.someservice.serviceConfig.StartLimitInterval = pkgs.lib.mkForce 0;
````
