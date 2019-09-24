From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 24 Sep 2019 18:09:27 +0000
Message-ID: <68809.c534680344@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-534680344
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I forgot to mention that you also need to add the firmware to your configuration:

```
  hardware.firmware = [ pkgs.amdgpu-navi10-firmware ];
```

but this should probably be done automatically when choosing the amdgpu driver
