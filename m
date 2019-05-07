From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Tue, 07 May 2019 08:52:30 +0000
Message-ID: <58834.rc281532636@nixpkgs.nixlore.dev>
In-Reply-To: <58834.rc279294702@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.rc279294702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r281532636
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -106,5 +106,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ cstrahan ma27 ];
> +    broken = true;

Hmm I see. Admittedly I'm slightly hesitant to patch the CMake files even further as it diverges pretty much from upstream already.

Due to `osquery` being slightly outdated and causing issues with further packages I guess that it should be fine for now to mark it as broken. I already have a local branch where I tried to bump/repackage osquery, but it's far from done. I hopefully have sufficient time for some more hacking next week, I can give this a try then :)
