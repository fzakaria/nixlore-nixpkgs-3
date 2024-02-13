From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Tue, 13 Feb 2024 08:34:04 +0000
Message-ID: <31611.c1940745703@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1940745703
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I'm doing this, which seems to work just fine:
> 
> ```nix
> services.openssh.authorizedKeysFiles =
>   lib.mkForce [ "/etc/ssh/authorized_keys.d/%u" ];
> ```

I just use

```nix
security.pam.sshAgentAuth.authorizedKeysFiles = lib.mkForce [ "/etc/ssh/authorized_keys.d/%u" ];
```

This still allows to login with user writable keys but not to use them for privilege elevation.
