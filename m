From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Mon, 18 Dec 2023 08:52:56 +0000
Message-ID: <31611.c1859829411@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1859829411
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrvsrx

Thanks, this looks like a nice solution.

I'm doing this, which seems to work just fine:

```nix
services.openssh.authorizedKeysFiles =
  lib.mkForce [ "/etc/ssh/authorized_keys.d/%u" ];
```

I guess the downside is that you can no longer specify authorized keys in `~/.ssh`, but IMO this seems more secure in general. Any other possible downsides I'm not seeing?
