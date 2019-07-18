From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Support SMTP without pw in the store
Date: Thu, 18 Jul 2019 08:04:36 +0000
Message-ID: <64741.c512710577@nixpkgs.nixlore.dev>
In-Reply-To: <64741@nixpkgs.nixlore.dev>
References: <64741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64741#issuecomment-512710577
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse you know what would scale a lot better? Something like this:
```
[gitea]
EXTRA_CONFIG_FILES = /var/lib/gitea/secrets.conf,/var/lib/secrets/gitea/smtp.conf
```
