From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 23:02:50 +0000
Message-ID: <602306.rc5079814784@nixpkgs.nixlore.dev>
In-Reply-To: <602306.patch.462313b74c80@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev> <602306.patch.462313b74c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#discussion_r5079814784
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -599,9 +596,6 @@ in
>                        "mlkem768x25519-sha256"
>                        "sntrup761x25519-sha512"
>                        "sntrup761x25519-sha512@openssh.com"
> -                      "curve25519-sha256"
> -                      "curve25519-sha256@libssh.org"
> -                      "diffie-hellman-group-exchange-sha256"

SSH has downgrade protection, and so when we drop algorithms from a server's KexAlgorithms, we're not raising the security of connections for all clients, we're instead just dropping support for some clients.

There is some balance, of course. We wouldn't want to allow clients to shoot themselves in the foot by using a null key exchange, but I'm also conscious of what the drop in support looks like in practice.

I've helped new NixOS users who did a NixOS install, and were then unable to SSH to that machine, because of compatibility issues with our KexAlgorithms. They had concluded NixOS was just broken: SSH connections to all their other machines just worked!

My preference here is to use the upstream defaults, as ~every major distribution does, ideally by just setting `default = null`, or otherwise just aligning to https://github.com/openssh/openssh-portable/blob/5e40d7ea67ed844661e51539d169c20f6c8cfc07/myproposal.h#L28-L35 which for this PR might be to add "ecdh-sha2-nistp384" and "ecdh-sha2-nistp521".
