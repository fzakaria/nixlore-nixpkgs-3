From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix directory creation
Date: Thu, 16 Jul 2020 17:57:17 +0000
Message-ID: <81104.c659574685@nixpkgs.nixlore.dev>
In-Reply-To: <81104@nixpkgs.nixlore.dev>
References: <81104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81104#issuecomment-659574685
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can temporarily leave home directory as it is and set `transmission.settings.download-dir` like the following snippet.
```
services.transmission.enable = true;
services.transmission.settings = {
download-dir = "/data/downloads/transmission";
incomplete-dir-enabled = false;
};
```
