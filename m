From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Wed, 30 Oct 2019 12:42:33 +0000
Message-ID: <63899.c547882843@nixpkgs.nixlore.dev>
In-Reply-To: <63899@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#issuecomment-547882843
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess another reason to not open ports by default is that users might be running other things on those ports already, which would then be open for anybody. An `openFirewall` option is like a warning sign to the user that ports are being opened, they should make sure those aren't used by something else already (the ports should ideally be mentioned in the description).

You could also add
```nix
{
  assertions = [{
    assertion = cfg.openFirewall;
    message = "You need to enable `programs.kdeconnect.openFirewall` to use KDEConnect, which opens ports ${portRange}.";
  }];
}
```

to make sure it's enabled.
