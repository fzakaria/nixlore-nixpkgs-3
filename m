From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20180627-beta -> 20190129-beta
Date: Wed, 30 Oct 2019 11:16:46 +0000
Message-ID: <70973.rc340556318@nixpkgs.nixlore.dev>
In-Reply-To: <70973.rc336791470@nixpkgs.nixlore.dev>
References: <70973@nixpkgs.nixlore.dev> <70973.rc336791470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70973#discussion_r340556318
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -32,21 +40,47 @@ in stdenv.mkDerivation {
>    hardeningDisable = [ "format" ];

Seems to come from https://github.com/NixOS/nixpkgs/commit/136562adab750df73f0f646fdc679bc71dcb9a68

Without it one gets:

```
../../external/qhull-2003.1/src/io.c:2169:3: error: format not a string literal and no format arguments [-Werror=format-security]
   fprintf(fp, endfmt);
   ^~~~~~~
```

I'll add a comment.
