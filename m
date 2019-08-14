From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-enter: add --silent to suppress activation script output
Date: Wed, 14 Aug 2019 12:38:14 +0000
Message-ID: <66588.rc313851060@nixpkgs.nixlore.dev>
In-Reply-To: <66588.rc313815947@nixpkgs.nixlore.dev>
References: <66588@nixpkgs.nixlore.dev> <66588.rc313815947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66588#discussion_r313851060
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -51,11 +55,20 @@ if [[ ! -e $mountPoint/etc/NIXOS ]]; then
>      exit 126

I'm not quite sure whether that's a good idea: if this error occurs, the command from `nixos-enter` isn't even run so silently failing (with an error code) could really confuse people.
I think we're good to print to `stderr` with `--silent` when there's an error in the `nixos-enter` script itself, especially since according to documentation, `--silence` only suppresses activation script output.
