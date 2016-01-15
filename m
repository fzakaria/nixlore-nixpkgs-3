From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Fri, 15 Jan 2016 13:23:04 +0000
Message-ID: <11817.c171959804@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-171959804
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles I have back ported the fixes without bumping the driver version in the fglrx-backport branch of my nixos fork. If you wouldn't mind testing it to see if the random colours in the console go away?
Booting into a known working generation and doing :

```
su -c 'nix-collect-garbage'
su -c 'nix-collect-garbage -d'
su -c 'nix-store --optimise'
```

Then building the back ported driver may help. Please let me know if amdcccle still works for you because it still does not here and I think it maybe something to do with a change within nixos unstable and not within the driver.
