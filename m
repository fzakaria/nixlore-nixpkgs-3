From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Tue, 16 Nov 2021 07:36:54 +0000
Message-ID: <75888.c969962797@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-969962797
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excepting if the `auto-optimize` feature is enabled, I don't know what could update a output store path. Do you have another example?

Regarding your patch, we could apply it on `dockerTools` only. Since it doesn't affect the output hash of produced images, we could revert it easily if there is a better solution. (Applying it globally is a much more complex decision :confused:)
