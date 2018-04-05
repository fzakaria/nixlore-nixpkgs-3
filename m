From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amd legacy catalyst-hd234k
Date: Thu, 05 Apr 2018 23:40:21 +0000
Message-ID: <38460.c379107998@nixpkgs.nixlore.dev>
In-Reply-To: <38460@nixpkgs.nixlore.dev>
References: <38460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38460#issuecomment-379107998
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there is. The driver is called "ati_unfree", so try setting:
```
services.xserver.videoDrivers = [ "ati_unfree" ];
nixpkgs.config.allowUnfree = true;
```

As you have probably noted there is no way to discover which video drivers are available, see issue https://github.com/NixOS/nixpkgs/issues/24801
