From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concerning logs linked to networking.interfaces.<name?>.tempAddress
Date: Mon, 04 May 2020 16:37:52 +0000
Message-ID: <86761.c623572567@nixpkgs.nixlore.dev>
In-Reply-To: <86761@nixpkgs.nixlore.dev>
References: <86761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86761#issuecomment-623572567
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried reproducing the error on 20.03 and nixpkgs master: The only way I can see this happening is if the interface doesn't exist.

If you are sure the interfaces do exist and the name is correct then it's possible they are not yet available by the time sysctl is run. If that's the case it doesn't matter because NixOS (besides the sysctl setting) adds a udev rule to configure any later interface as soon as is detected.

Also note that if IPv6 is enabled (which should be the default) then `tempAddress = "default"` is the default setting for all IPv6 interfaces. So, if you previously had these lines in your config you can removed them as they are redundant since, I think, NixOS 20.03.
