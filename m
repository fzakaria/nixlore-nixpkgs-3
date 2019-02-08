From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-selinux-policy: init at 1.0
Date: Fri, 08 Feb 2019 20:35:23 +0000
Message-ID: <46612.c461938328@nixpkgs.nixlore.dev>
In-Reply-To: <46612@nixpkgs.nixlore.dev>
References: <46612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46612#issuecomment-461938328
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar the policy, in fact, is currently only of use for other distributions than NixOS. However it has to be loaded into the host system's SELinux configuration and there is no mechanism to do this yet except for the one I added to Nix' installer in NixOS/nix#2670, plus files have to be re-labeled unless they had been previously been installed by Nix.

Keeping the policy separate from Nix has purely pragmatic advantages: It can thus be modified without requiring a separate release of Nix. 

The effect of the policy, once fully integrated, is global: It affects the future labeling of all files in the Nix store and makes it at least possible to run systemd services based on files from the Nix store on SELinux systems. 

I should've probably explained this much earlier, in the description. In any case, the resulting file has to be inserted using `semodule -i`, first. The mechanism to apply newer versions of the policy should probably also be added to Nix later, as labels have to be restored retroactively.

If you still think it shouldn't go to nixpkgs but Nix, I'm perfectly fine with closing the PR and moving the policy to the aforementioned PR to Nix. However hosting the policy with Nix will complicate future updates to the policy, and I think there are no advantages in not having the policy in nixpkgs except for purely idealistic ones.
