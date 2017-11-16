From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 12:58:31 +0000
Message-ID: <31715.rc151405940@nixpkgs.nixlore.dev>
In-Reply-To: <31715.patch.05f5ab7ca1a0@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev> <31715.patch.05f5ab7ca1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#discussion_r151405940
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -438,13 +438,53 @@ rec {
>         => true
>         isStorePath pkgs.python
>         => true
> +       isStorePath ./types.nix
> +       => true

That should have always been handled like this. I’d count it as a bug fix.
