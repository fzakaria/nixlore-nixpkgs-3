From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [19.03] gitlab 12.1.6 -> 2.2.3
Date: Fri, 30 Aug 2019 16:23:07 +0000
Message-ID: <67773.rc319585625@nixpkgs.nixlore.dev>
In-Reply-To: <67773.patch.67b7ba6ab208@nixpkgs.nixlore.dev>
References: <67773@nixpkgs.nixlore.dev> <67773.patch.67b7ba6ab208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67773#discussion_r319585625
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "8.8.1";
>  
>    src = fetchFromGitLab {
>      owner = "gitlab-org";
>      repo = "gitlab-workhorse";
>      rev = "v${version}";
> -    sha256 = "1zlngc498hnzbxwdjn3ymr0xwrnfgnzzhn9lyf37yfbjl8x28n3z";
> +    sha256 = "02a1z2nky31acd17q2n4pi4jkbkr6x6frfi6qlcsmfza0x0kzpc0";

for darwin, it looks like there's a different release of this, or somehow getting a different hash:
```
hash mismatch in fixed-output derivation '/nix/store/kmrla6v72mv9gjk1pm9nwi7mlnsl4qis-source':
  wanted: sha256:02a1z2nky31acd17q2n4pi4jkbkr6x6frfi6qlcsmfza0x0kzpc0
  got:    sha256:0dfzib24a23z92jw2h3pzbl1d7m56rbf36l55mblwhx7nhan9v2g
```
