From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sha1collisiondetection: init -> unstable-2017-02-21
Date: Fri, 24 Feb 2017 08:05:16 +0000
Message-ID: <23114.rc102894727@nixpkgs.nixlore.dev>
In-Reply-To: <23114.rc102794821@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev> <23114.rc102794821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114#discussion_r102894727
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sha1collisiondetection/default.nix b/pkgs/tools/security/sha1collisiondetection/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchFromGitHub, libtool }:
> +
> +stdenv.mkDerivation  rec {
> +  pname = "sha1collisiondetection";
> +  version = "git-20170221";

@joachifm : sha1sum is broken, because it implements a hashing algorithm that is now known to be broken. This tool implements exactly that same algorithm, but as it calculates the hash it *also* does a thorough check on whether the object for which the hash is requested has not been manipulated as described in the paper by Stevens et al. In the latter case, it will detect this, and the result is *another* SHA1 - meaning the user is alarmed and the attack has failed. 

My argument is thus, that there is no reason to keep the sha1sum as it is in NixOS - its only function can be dealt with by this tool better (the new version is twice as fast). And the new tool has the advantage of protection against a core weakness in that only function of the tool, namely using hashes to protect the integrity of objects downloaded from untrusted sources like the internet. 

So I'd rename sha1sum into sha1sum.legacy and symlink the new tool to sha1sum. This is partially orthogonal to addressing the possibility of having collisions in NixOS in the first place (all other uses of sha1sum by users of NixOS should benefit as well), if it weren't for the fact that it actually *does* mitigate the risk of having 8000+ hashes still in place. These should be safe against this collision attack. And did I mention that it is over twice as fast?
