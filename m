From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Thu, 07 Oct 2021 04:09:46 +0000
Message-ID: <85039.rc723834744@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc693528235@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc693528235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r723834744
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vm-tools/default.nix b/pkgs/os-specific/linux/vm-tools/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "vm-tools";
> +  inherit (linux) version src;
> +
> +  makeFlags = [ "sbindir=${placeholder "out"}/bin" ];
> +
> +  preConfigure = "cd tools/vm";

i'm again not sure i'm parsing the comment correctly,
i'm going with the interpretation of the above as:
"commands should always be in indented strings as the lack of a newline at the end of a regular string has caused very hard to find bugs in the past"

this sounds like an implementation bug to me, which i don't think is a good reason to make working code uglier
it may be a good thing to have in the documentation or a style guide
but even taking this as a rule of thumb, given how simple this line is and how unlikely it is this line will ever change,
i think this is an acceptable deviation

if i understand the objection correctly,
would adding an explicit newline (`\n`) at the end of the string fix the mentioned bug? (that's not present here)
and would that be an acceptable compromise?
