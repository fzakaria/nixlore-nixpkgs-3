From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager with L2TP and IPSec VPN is tricky to configure under sway, and sometimes doesn't work
Date: Wed, 17 Jul 2019 15:43:00 +0000
Message-ID: <64965.c512336910@nixpkgs.nixlore.dev>
In-Reply-To: <64965@nixpkgs.nixlore.dev>
References: <64965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-512336910
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what does create it eventually, but it appears the plugin expects the file to exist so we should just do exactly that.

```
environment.etc."ipsec.secrets".text = ''
  include ipsec.d/ipsec.nm-l2tp.secrets
'';
```

It doesn't help that it expects it to be mutable, so maybe we can handle this within the NM module to add more secrets. Though it would probably duplicate what the strongswan module does.
