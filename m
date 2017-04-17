From: "jeremiehuchet" <jeremiehuchet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hid_apple kernel module parameters not working
Date: Mon, 17 Apr 2017 02:09:01 +0000
Message-ID: <20906.c294390389@nixpkgs.nixlore.dev>
In-Reply-To: <20906@nixpkgs.nixlore.dev>
References: <20906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20906#issuecomment-294390389
X-GitHub-Login: jeremiehuchet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I did like https://gist.github.com/dmjio/3679898135b25fa49723 and passed module options using the bootloader kernel params
```
boot.kernelParams = [
  "hid_apple.fnmode=2"
];
```
