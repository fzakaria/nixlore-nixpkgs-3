From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Fri, 22 Nov 2019 10:06:57 +0000
Message-ID: <71389.rc349519642@nixpkgs.nixlore.dev>
In-Reply-To: <71389.rc349214783@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.rc349214783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r349519642
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-zign/default.nix b/pkgs/development/python-modules/stups-zign/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = version;
> +    sha256 = "1vk6pnprnd5lfx96hc2c1n7kwh99f260r730x4y2h7lamlv82fh4";
> +  };
> +
> +  patches = [
> +    # pytest 5 is currently unsupported. Fetch and apply a pr that resolves this.
> +    (fetchpatch {
> +      url = https://github.com/zalando-stups/zign/pull/64.patch;

> do you mind using
> 
> if they have revisions (for some reason), then the hash will change

Good point, I've updated the pr
