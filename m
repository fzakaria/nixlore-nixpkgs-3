From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Harden ssh config defaults and remove old host key support
Date: Sat, 18 Nov 2017 20:04:43 +0000
Message-ID: <31763.rc151845823@nixpkgs.nixlore.dev>
In-Reply-To: <31763.rc151792727@nixpkgs.nixlore.dev>
References: <31763@nixpkgs.nixlore.dev> <31763.rc151792727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31763#discussion_r151845823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -363,14 +358,21 @@ in
>            HostKey ${k.path}
>          '')}
>  
> -        # Allow DSA client keys for now. (These were deprecated
> -        # in OpenSSH 7.0.)
> -        PubkeyAcceptedKeyTypes +ssh-dss

can be found here: `nixos/doc/manual/release-notes/rl-1803.xml`
