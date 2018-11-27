From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Tue, 27 Nov 2018 03:29:11 +0000
Message-ID: <49633.rc236508890@nixpkgs.nixlore.dev>
In-Reply-To: <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev> <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#discussion_r236508890
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      url = "https://get.pulumi.com/releases/sdk/pulumi-v${version}-linux-x64.tar.gz";
> +      sha256 = "16qgy2pj3xkf1adi3882fpsl99jwsm19111fi5vzh1xqf39sg549";
> +    }
> +    else if (stdenv.system == "x86_64-darwin") then fetchurl {
> +      url = "https://get.pulumi.com/releases/sdk/pulumi-v${version}-darwin-x64.tar.gz";
> +      sha256 = "18ck9khspa0x798bdlwk8dzylbsq7s35xmla8yasd9qqlab1yy1a";
> +    }
> +    else throw "platform not ${stdenv.system} supported!";

Perhaps `"platform ${stdenv.system} is not supported!"`
