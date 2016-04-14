From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] r-modules: update CRAN, add Bioconductor data packages
Date: Thu, 14 Apr 2016 15:29:07 +0000
Message-ID: <14144.c210003737@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144#issuecomment-210003737
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wondered about that since I couldn't find it documented anywhere. Looks like I wanted `--option build-use-chroot true` instead, right? Enabled that and now everything is failing as it should! (Sounds weird to say) Is it normally enabled by default? I remember setting `useChroot = false` in my global config when first trying Nix because it fixed something I was working on, and maybe I've been subtly messing up all my packages since then. Thanks for pointing it out! Is the difference mainly that chroot is the "proper" way to do it and `--pure` is a less-pure version that's nicer for interactive use because it keeps your `.profile`?
