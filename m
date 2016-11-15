From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include the force_bind package
Date: Tue, 15 Nov 2016 18:23:13 +0000
Message-ID: <20306.c260723312@nixpkgs.nixlore.dev>
In-Reply-To: <20306@nixpkgs.nixlore.dev>
References: <20306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20306#issuecomment-260723312
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik 

> or it need to be packaged in conjuction with something, which will use it.

actually I thought this will be used this way 

```
systemd.services.foobar.script = ''
  LD_PRELOAD="${pkgs.force_bind}/lib/force_bind.so:$LD_PRELOAD" \
  FORCE_BIND_PORT_V4=${cfg.port} \
  foobar
'';
```

or an equivalent with `wrapProgram`.

Any other API will be much more intrusive for nixpkgs IMO. Can you share an example of how you'd like to use this `force_bind` in Nix?
