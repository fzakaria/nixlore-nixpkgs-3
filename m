From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Tue, 22 Sep 2020 08:12:08 +0000
Message-ID: <86480.c696574229@nixpkgs.nixlore.dev>
In-Reply-To: <86480@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#issuecomment-696574229
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if steam module and wiki page have diverged slightly.
The wiki page has the following example at the top:
![image](https://user-images.githubusercontent.com/1239156/93858101-f88b6880-fcfe-11ea-9824-7033890179ae.png)

The specific difference is the following line:
`hardware.opengl.extraPackages32 = with pkgs.pkgsi686Linux; [ libva ];`

This isn't present in the current steam module.

I'm not sure if this is a deviation, or if it just happens to be part of a larger "example" nix file and isn't actually relevant to running steam.

If the former, this should be made consistent.
If the latter, it should be removed as it is confusing.
