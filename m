From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 22:34:43 +0000
Message-ID: <85334.rc410500954@nixpkgs.nixlore.dev>
In-Reply-To: <85334.rc410472061@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.rc410472061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r410500954
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -83,8 +109,10 @@ in stdenv.mkDerivation {
>      "-Dtests=false"
>      "-Dimportd=true"
>      "-Dlz4=true"
> +    "-Dhomed=false"

I'd prefer to set this to true, once it's verified to work and there's a test for it, but deliberately set it to false until them (as stated in the commit message).

I don't see much value in providing another systemd package for "experimental/untested features" - I'd expect people fiddling with this to be able to import systemd from their wip checkout.
