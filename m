From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wishbone-tool: init at 0.2.8
Date: Thu, 22 Aug 2019 11:10:14 +0000
Message-ID: <67220.rc316621479@nixpkgs.nixlore.dev>
In-Reply-To: <67220.rc316539761@nixpkgs.nixlore.dev>
References: <67220@nixpkgs.nixlore.dev> <67220.rc316539761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67220#discussion_r316621479
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/wishbone-tool/default.nix b/pkgs/development/tools/misc/wishbone-tool/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "wishbone-tool";
> +  inherit version;
> +  src = "${src}/wishbone-tool";
> +  cargoSha256 = "0pj8kf6s1c666p4kc6q1hlvaqm0lm9aqnsx5r034g1y8sxnnyri2";
> +  buildInputs = [ libusb ];
> +
> +  # as of 0.2.8, the .cargo/config is missing a final newline
> +  preConfigure = "echo >> .cargo/config";

Hm. Seems to work now, I think a later commit broke the newline.
