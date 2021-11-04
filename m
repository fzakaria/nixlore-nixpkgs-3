From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Thu, 04 Nov 2021 00:59:03 +0000
Message-ID: <82751.c960349031@nixpkgs.nixlore.dev>
In-Reply-To: <82751@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#issuecomment-960349031
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I used the following as an evaluation-time check against accidentally mis-spelling systemd service names, like so:

```nix
# Example:
#   serviceUnitOf cfg.systemd.services.myservice == "myservice.service"

serviceUnitOf = service: "${service._module.args.name}.service";
```

It errored nicely when you tried to refer to a service that wasn't actually available.

This now no longer works in the places I use it (e.g. top-level nixops deployments).

Do you happen to know what I can use instead?
