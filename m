From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: patch ruby shebangs for executable scripts in gems
Date: Thu, 17 Dec 2026 23:58:18 +0000
Message-ID: <601321.rc4970962919@nixpkgs.nixlore.dev>
In-Reply-To: <601321.patch.800e68dae08b@nixpkgs.nixlore.dev>
References: <601321@nixpkgs.nixlore.dev> <601321.patch.800e68dae08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601321#discussion_r4970962919
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -329,6 +329,10 @@ let
>                $rbConfig $out/lib/libruby*
>            '';
>  
> +          postFixup = ''
> +            HOST_PATH=$out/bin patchShebangs --host $out/lib/ruby/gems

Would such scripts always ask (and only ask) for commands that `ruby` provides?
