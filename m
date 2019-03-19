From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compcert: fix source hash
Date: Tue, 19 Mar 2019 14:34:03 +0000
Message-ID: <57848.rc266919050@nixpkgs.nixlore.dev>
In-Reply-To: <57848.rc266391537@nixpkgs.nixlore.dev>
References: <57848@nixpkgs.nixlore.dev> <57848.rc266391537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57848#discussion_r266919050
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/compcert/default.nix b/pkgs/development/compilers/compcert/default.nix
> @@ -16,15 +16,14 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url    = "http://compcert.inria.fr/release/${name}.tgz";

@worldofpeace is saying that by using the Git repository tags to fetch rather than the inria.fr server, there will probably be no force pushes to master which would retroactively invalidate hashes. Which I'd agree with, and probably would make it more stable in the future if this repeatedly happens -- but in this case we don't even know what changed, unfortunately (there are no commits to CompCert since the 3.5 tag was posted, which is odd...)
