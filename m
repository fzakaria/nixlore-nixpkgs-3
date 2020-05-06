From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.ldap: remove
Date: Wed, 06 May 2020 12:05:23 +0000
Message-ID: <87004.rc420737881@nixpkgs.nixlore.dev>
In-Reply-To: <87004.patch.450f8a44f9bb@nixpkgs.nixlore.dev>
References: <87004@nixpkgs.nixlore.dev> <87004.patch.450f8a44f9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87004#discussion_r420737881
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -164,7 +164,6 @@ in
>    kubernetes.rbac = handleTestOn ["x86_64-linux"] ./kubernetes/rbac.nix {};
>    latestKernel.hardened = handleTest ./hardened.nix { latestKernel = true; };
>    latestKernel.login = handleTest ./login.nix { latestKernel = true; };
> -  ldap = handleTest ./ldap.nix {};

This is fine. We still have much simpler test called `openldap.nix`.
