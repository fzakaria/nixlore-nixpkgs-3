From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Harden ssh config defaults and remove old host key support
Date: Fri, 17 Nov 2017 21:23:45 +0000
Message-ID: <31763.rc151792727@nixpkgs.nixlore.dev>
In-Reply-To: <31763.patch.2a8bd9e2a11a@nixpkgs.nixlore.dev>
References: <31763@nixpkgs.nixlore.dev> <31763.patch.2a8bd9e2a11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31763#discussion_r151792727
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

This should be mentioned in the release notes. Otherwise people might get locked out.

**UPDATE** maybe this  was already removed in openssh.
