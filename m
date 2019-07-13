From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv dns broken when hosts resolv.conf is a symlink
Date: Sat, 13 Jul 2019 02:06:13 +0000
Message-ID: <59086.c511078633@nixpkgs.nixlore.dev>
In-Reply-To: <59086@nixpkgs.nixlore.dev>
References: <59086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59086#issuecomment-511078633
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking for something else and found this issue.

Huh, that is painful, and doesn't seem like it should be reliable on NixOS either. I guess this explains why `systemd-nspawn` either bind-mounts or copies `resolv.conf` into the container.

I bet /etc/zoneinfo and /etc/localtime are broken for you as well, right? Those point into the Nix store on NixOS but IIRC they point into /usr somewhere on most distros, and that directory is not bind-mounted because it's what's supposed to be built for the chroot...

I see there's been a fair bit of commit activity on the whole build-fhs-userenv directory since the version you linked to. I haven't checked whether any of it is relevant to your issue but you might want to take a look at nixpkgs master.

I think the quick workaround for you, if you're using the version you linked to, is to remove `${env}/*` from this line: https://github.com/NixOS/nixpkgs/blob/5e5e57c5728722450091160b2b0dbf53a311b230/pkgs/build-support/build-fhs-userenv/default.nix#L14

Then it should just symlink /host/etc to /etc and your symlink to /etc/resolvconf will work fine.

I'm not sure what a good long-term fix is though.
