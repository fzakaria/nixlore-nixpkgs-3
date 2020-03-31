From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Tue, 31 Mar 2020 10:33:41 +0000
Message-ID: <76552.c606540986@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552#issuecomment-606540986
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this as I will (some when in the future) create a PR with broader changes for permissions of services/modules - as mentioned in that discourse thread^ (https://discourse.nixos.org/t/nixpkgs-policy-as-for-systemd-prestart-setup-scripts-vs-systemd-tmpfiles/5839/1).

In the meantime, I'm using:

```nix
    systemd.services.transmission.serviceConfig.ExecStartPre = pkgs.lib.mkForce null;
```
