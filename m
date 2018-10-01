From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-specific systemd patch makes tmpfiles.d unreliable
Date: Mon, 01 Oct 2018 14:50:56 +0000
Message-ID: <47550.c425936520@nixpkgs.nixlore.dev>
In-Reply-To: <47550@nixpkgs.nixlore.dev>
References: <47550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47550#issuecomment-425936520
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for the pointer. I also needed to see the other half of the implementation (e.g. https://github.com/NixOS/nixops/blob/v1.6.1/nixops/backends/__init__.py#L209). It seems to me that the best fix for that is to override `sshd.service` with these options:

```
DefaultDependencies=no
Conflicts=shutdown.target
Before=shutdown.target multi-user.target
```

That drops `sshd.service`'s `After` dependencies on `basic.target` and `sysinit.target` but should keep all the other dependencies it has today.

I'd apply this override in `nixops/nix/keys.nix` so it doesn't affect any NixOS configurations that aren't deployed using NixOps. You could even limit it to `!config.deployment.storeKeysOnMachine && config.deployment.keys != {}`.

@volth True, but `switch-to-configuration` re-runs `systemd-tmpfiles` before (re)starting units, as of NixOS 17.03 (4e4161c21268d6952f0f0f5130414e30dcf5cd97). So the issue I described is the only one I'm aware of at this point.
