From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Append extraConfig to the generated config
Date: Sun, 30 Mar 2014 18:49:14 +0000
Message-ID: <1610.c39035198@nixpkgs.nixlore.dev>
In-Reply-To: <1610@nixpkgs.nixlore.dev>
References: <1610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1610#issuecomment-39035198
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I can't reproduce this. If I put:

```
  services.openssh.extraConfig = "PermitTunnel yes";
```

in my configuration.nix, it's appended to the end of sshd_config.
