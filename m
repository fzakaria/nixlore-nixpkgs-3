From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Harden ssh config defaults and remove old host key support
Date: Fri, 17 Nov 2017 21:28:07 +0000
Message-ID: <31763.rc151793566@nixpkgs.nixlore.dev>
In-Reply-To: <31763.rc151792727@nixpkgs.nixlore.dev>
References: <31763@nixpkgs.nixlore.dev> <31763.rc151792727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31763#discussion_r151793566
X-GitHub-Login: jeaye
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

Yep, this is important to mention in the release notes. I don't think it's been fully removed yet, just deprecated. 

> OpenSSH 7.0 and greater similarly disable the ssh-dss (DSA) public key algorithm. It too is weak and we recommend against its use. It can be re-enabled using the HostKeyAlgorithms configuration option:

https://www.openssh.com/legacy.html
