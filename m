From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Fri, 15 May 2020 21:41:32 +0000
Message-ID: <87887.rc426059802@nixpkgs.nixlore.dev>
In-Reply-To: <87887.r412982162@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.r412982162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426059802
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  pkgs ? import <nixpkgs> {}

Do not import nixpkgs here. This will be provided from outside. The argument list needs a through clearing. Please have a look at other default.nix files in nixpkgs.
