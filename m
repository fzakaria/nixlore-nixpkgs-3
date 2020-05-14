From: "energizah" <energizah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch seems to hang (waiting for a password?)
Date: Thu, 14 May 2020 00:48:13 +0000
Message-ID: <23323.c628320935@nixpkgs.nixlore.dev>
In-Reply-To: <23323@nixpkgs.nixlore.dev>
References: <23323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23323#issuecomment-628320935
X-GitHub-Login: energizah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had

```nix
{networking.interfaces.wlp4s0.useDHCP = true;}
```

but the `wlp4s0` interface didn't exist. Replacing that `wlp4s0` with an existing interface solved the hang.
