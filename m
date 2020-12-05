From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Sat, 05 Dec 2020 12:04:49 +0000
Message-ID: <84939.rc536713315@nixpkgs.nixlore.dev>
In-Reply-To: <84939.rc533135094@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev> <84939.rc533135094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#discussion_r536713315
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6452,6 +6452,10 @@ in {
>  
>    salmon-mail = callPackage ../development/python-modules/salmon-mail { };
>  
> +  sane = disabledIf (!isPy3k) (callPackage ../development/python-modules/sane {

Since python2 is no longer built by default, I removed the disabledIf totally.
