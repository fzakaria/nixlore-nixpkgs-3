From: "trdempsey" <trdempsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 3.17 with iwlwifi needs CONFIG_FW_LOADER_USER_HELPER_FALLBACK=y
Date: Sun, 19 Oct 2014 13:14:32 +0000
Message-ID: <4552.c59649436@nixpkgs.nixlore.dev>
In-Reply-To: <4552@nixpkgs.nixlore.dev>
References: <4552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4552#issuecomment-59649436
X-GitHub-Login: trdempsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the same problem with the r8723au driver. Adding 

boot.kernelParams = [ "firmware_class.path=${config.hardware.firmware}" ];

to configuration.nix seems to be a work around.
