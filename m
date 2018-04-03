From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sublime dev
Date: Tue, 03 Apr 2018 17:18:04 +0000
Message-ID: <38383.rc178898901@nixpkgs.nixlore.dev>
In-Reply-To: <38383.patch.4685dc70e8d5@nixpkgs.nixlore.dev>
References: <38383@nixpkgs.nixlore.dev> <38383.patch.4685dc70e8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38383#discussion_r178898901
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/3/packages.nix b/pkgs/applications/editors/sublime/3/packages.nix
> @@ -0,0 +1,18 @@
> [...]
> +    } {};
> +
> +    sublime3 = common rec {
> +      buildVersion = "3143";
> +      x32sha256 = "0dgpx4wij2m77f478p746qadavab172166bghxmj7fb61nvw9v5i";
> +      x64sha256 = "06b554d2cvpxc976rvh89ix3kqc7klnngvk070xrs8wbyb221qcw";    
> +    } {};
> +  }

the `rec` keywords in this file don't seem to be necessary. `rec` is useful to re-export keys of the current attrset as similarly-named variables into the local scope.
