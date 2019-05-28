From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add options for declarative device/folder config
Date: Tue, 28 May 2019 13:35:53 +0000
Message-ID: <59985.c496519125@nixpkgs.nixlore.dev>
In-Reply-To: <59985@nixpkgs.nixlore.dev>
References: <59985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59985#issuecomment-496519125
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, If you haven't enabled anything with a declarative option that is indeed a bug and I would be happy to fix it. there are 2 options (overrideFolder, overrideDevice) which should only be needed if any device/folder is declarative configured.
For now as a workaround you could try setting:
```
services.syncting.declarative = {
  overrideDevice = false;
  overrideFolder = false;
};
```
