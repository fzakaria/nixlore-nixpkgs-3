From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: init at 20170719 and corresponding NixOS module
Date: Thu, 05 Oct 2017 14:01:11 +0000
Message-ID: <30050.rc142945703@nixpkgs.nixlore.dev>
In-Reply-To: <30050.rc142431217@nixpkgs.nixlore.dev>
References: <30050@nixpkgs.nixlore.dev> <30050.rc142431217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30050#discussion_r142945703
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    rev    = "27355d88affd740330174a7c2bae9f50b9efce56";
> +    sha256 = "0cpywj73jmyijjc5hs3b00argjsdwpqzmhawbxkx3mc2l4sgzc88";
> +  };
> +
> +  propagatedBuildInputs = with python2Packages; [ argparse pytz ];
> +
> +  prePatch = ''
> +    siteDir=$(toPythonPath $out)

For the record, I have no issue at all with your version but I'm genuinely curious about the reason.
