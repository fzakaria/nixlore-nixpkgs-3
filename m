From: "lukasoyen" <lukasoyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Intel Vulkan driver for mesa 12.0.1
Date: Wed, 31 Aug 2016 20:35:58 +0000
Message-ID: <17993.c243892805@nixpkgs.nixlore.dev>
In-Reply-To: <17993@nixpkgs.nixlore.dev>
References: <17993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17993#issuecomment-243892805
X-GitHub-Login: lukasoyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had indeed an error about missing DRI3 support. As proposed in the [arch wiki](https://wiki.archlinux.org/index.php/Vulkan#Error_-_vulkan:_No_DRI3_support) I added some xserver configuration. This could maybe be done automatically, but this is again the point where my knowledge of nix comes to an end. :)

`
services.xserver.deviceSection = '' Option      "DRI"    "3" '';
`
