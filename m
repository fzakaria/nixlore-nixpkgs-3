From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Preview: add NixOS modules for OpenStack Nova, Keystone, Neutron, Glance
Date: Fri, 06 Nov 2015 15:19:27 +0000
Message-ID: <10839.c154435788@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839#issuecomment-154435788
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently to enable all four services you just do:

```
  virtualisation.keystone.enableSingleNode = true;
  virtualisation.glance.enableSingleNode = true;
  virtualisation.neutron.enableSingleNode = true;
  virtualisation.nova.enableSingleNode = true;
```

this will soon change when I'll factor out hardcoded settings.
