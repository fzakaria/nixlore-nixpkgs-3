From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog 5: dd-agent.service misses gohai dependency
Date: Thu, 24 May 2018 09:06:30 +0000
Message-ID: <39810.c391643814@nixpkgs.nixlore.dev>
In-Reply-To: <39810@nixpkgs.nixlore.dev>
References: <39810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39810#issuecomment-391643814
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've submitted #41015 to fix this issue.

We've worked around it until this is released by adding the `gohai` derivation to our NixOS configuration repository and adding it to the unit's path, like so:

```nix
# Add gohai dependency to unit's $PATH.
# See: https://github.com/NixOS/nixpkgs/issues/39810
systemd.services.dd-agent.path = [ pkgs.gohai ];
```

NixOS will merge that option together with the already existing derivations on the unit's path, so it doesn't break the existing configuration.

We've been running this change on a dozen or so live-servers and it works fine.
