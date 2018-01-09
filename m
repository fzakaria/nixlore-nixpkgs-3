From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Tue, 09 Jan 2018 02:59:05 +0000
Message-ID: <33619.c356165332@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-356165332
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that should work with amdgpu out of the box, try `videoDrivers = [ "amdgpu" ];`

Also, which kernel are you on?  If it's 4.9, you can try `boot.kernelPackages = pkgs.linuxPackages_latest;`, which should get you 4.14, or `boot.kernelPackages = pkgs.linuxPackages_testing;` which should get you 4.15 (older release candidate).

I'm just testing 4.15-rc7, which was released yesterday.  If none of the above works, I'll give you the config for that, and if that still doesn't work, I'll try to take a look at amdgpu-pro.
