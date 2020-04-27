From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nixos-rebuild fails to switch system configuration
Date: Mon, 27 Apr 2020 10:16:08 +0000
Message-ID: <86047.c619882387@nixpkgs.nixlore.dev>
In-Reply-To: <86047@nixpkgs.nixlore.dev>
References: <86047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86047#issuecomment-619882387
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root account was expired. In `/etc/shadow`:

```
root:!:::::::
```

Fixed it for me. Unsure if the previous value was due to `nixos-install --no-root-passwd` or if I messed something up myself. 

Anyway, `nixos-rebuild` should not require that root is able to `sudo`. Probably irrelevant though.
