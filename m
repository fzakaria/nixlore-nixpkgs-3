From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSHD doesn't work.
Date: Fri, 23 Jun 2017 02:38:15 +0000
Message-ID: <26776.c310555407@nixpkgs.nixlore.dev>
In-Reply-To: <26776@nixpkgs.nixlore.dev>
References: <26776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26776#issuecomment-310555407
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual problem here is [this line](https://github.com/NixOS/nixpkgs/blob/6fb9f892382b4b091fc9edcae00e2eb4c0729bda/nixos/modules/profiles/installation-device.nix#L55), so @MrSorcus adding the following line in your configuration should fix that:

```
systemd.services.sshd.wantedBy = lib.mkOverride 40 [ "multi-user.target" ];
```

For the installer image it makes sense to remove `sshd` from `multi-user.target`, because it allows the user to optionally enable `openssh` at runtime via `systemctl start sshd`.
