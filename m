From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update Steam
Date: Thu, 14 Feb 2019 19:03:51 +0000
Message-ID: <55675.c463750853@nixpkgs.nixlore.dev>
In-Reply-To: <55675@nixpkgs.nixlore.dev>
References: <55675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55675#issuecomment-463750853
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlorianFranzen yes, steam does some updates...

![screenshot from 2019-02-14 19-49-12](https://user-images.githubusercontent.com/91113/52809989-d9901380-3091-11e9-8328-3cb4091a0faf.png)

![screenshot from 2019-02-14 19-50-31](https://user-images.githubusercontent.com/91113/52810004-de54c780-3091-11e9-8d61-de18aa93ba7a.png)

But the versions have different schemes.

@nyanloutre there is one:

```
[davidak@X230:~/Downloads]$ diff steam/lib/udev/rules.d/60-steam-vr.rules steam2/lib/udev/rules.d/60-steam-vr.rules 
21a22
> KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="28de", ATTRS{idProduct}=="2102", TAG+="uaccess"

```
