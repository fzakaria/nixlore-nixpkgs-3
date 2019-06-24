From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Mon, 24 Jun 2019 17:16:59 +0000
Message-ID: <63585.rc296827479@nixpkgs.nixlore.dev>
In-Reply-To: <63585.rc296031551@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev> <63585.rc296031551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#discussion_r296827479
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -87,6 +87,8 @@ stdenv.mkDerivation rec {
>      ++ optional stdenv.isDarwin "--disable-libutil"
>      ++ optional (!linkOpenssl) "--without-openssl";
>  
> +  buildFlags = [ "SSH_KEYSIGN=/run/wrappers/bin/ssh-keysign" ];

> Can we just do SSH_KEYSIGN=ssh-keysign? Non-NixOS users will not have this directory

Nope, not without patching [the code that uses that information](https://github.com/openssh/openssh-portable/blob/8de52eb224143783a49f9bddd9ab7800022a8276/sshconnect2.c#L1883). If we're picking that solution, I'm perfectly fine with it and I'll amend my patch to do that instead.

> If not, at least make the path an argument to the derivation?

I considered this, but wasn't sure what to name the parameter. Perhaps `sshKeySignPath`?
