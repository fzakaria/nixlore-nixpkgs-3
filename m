From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Mon, 02 Oct 2017 14:41:53 +0000
Message-ID: <29873.c333555303@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-333555303
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the commit above and added brackets around:
```
networkmanager_strongswan.overrideAttrs (attrs: {
  configureFlags = [ "--with-charon=${strongswan}/libexec/ipsec/charon-nm" ];
})
```

But still untested
