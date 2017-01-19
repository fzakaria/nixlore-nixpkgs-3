From: "vith" <vith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hid_apple kernel module parameters not working
Date: Thu, 19 Jan 2017 23:34:09 +0000
Message-ID: <20906.c273932704@nixpkgs.nixlore.dev>
In-Reply-To: <20906@nixpkgs.nixlore.dev>
References: <20906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20906#issuecomment-273932704
X-GitHub-Login: vith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem here, but with a Matias Quiet Pro *for PC* keyboard that needs `fnmode=2`.

Setting the parameter manually every boot with `echo 2 | sudo tee /sys/module/hid_apple/parameters/fnmode` works but
```
  boot.extraModprobeConfig = ''
    options hid_apple fnmode=2
  '';
```
does not.
