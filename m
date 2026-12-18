From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: patch ruby shebangs for executable scripts in gems
Date: Fri, 18 Dec 2026 08:55:23 +0000
Message-ID: <601321.rc4975164219@nixpkgs.nixlore.dev>
In-Reply-To: <601321.rc4970962919@nixpkgs.nixlore.dev>
References: <601321@nixpkgs.nixlore.dev> <601321.rc4970962919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601321#discussion_r4975164219
X-GitHub-Login: SFrijters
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

I hadn't until you asked about it, I'd just checked that the shebangs were correct and it just made sense to me that scripts bundled with the base ruby interpreter would not need additional modules.
