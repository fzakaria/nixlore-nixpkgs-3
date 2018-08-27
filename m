From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 09:02:14 +0000
Message-ID: <45637.rc212910859@nixpkgs.nixlore.dev>
In-Reply-To: <45637.r149633150@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev> <45637.r149633150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212910859
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -91,7 +91,7 @@ in rec {
>  
>        testDriverName = with builtins;
>          if testNameLen > maxTestNameLen then
> -          abort ("The name of the test '${name}' must not be longer than ${toString maxTestNameLen} " +
> +          throw ("The name of the test '${name}' must not be longer than ${toString maxTestNameLen} " +

Programmer error, `abort`.
