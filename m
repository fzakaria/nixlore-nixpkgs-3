From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/containers-restart_networking: disable on Hydra
Date: Sun, 23 Sep 2018 08:38:55 +0000
Message-ID: <47183.c423800841@nixpkgs.nixlore.dev>
In-Reply-To: <47183@nixpkgs.nixlore.dev>
References: <47183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47183#issuecomment-423800841
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I think this is a real bug where the subsequent reconfigs lose the br0 association on each of the host-side veths. Adding the following after each reconfiguration shows this (cannot restart due to a tmp unmount failure?)

```
      $client->succeed("systemctl stop container\@webserver");
      $client->succeed("systemctl start container\@webserver");
```
