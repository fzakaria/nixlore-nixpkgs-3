From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Wed, 18 Mar 2020 21:03:01 +0000
Message-ID: <82410.rc394638077@nixpkgs.nixlore.dev>
In-Reply-To: <82410.rc394560538@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.rc394560538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r394638077
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -12,11 +12,14 @@
> [...]
> -    inherit pname version;
> -    sha256 = "130frig5bznfacqp9jwbshmbqd2xw3ixdspsbkrwsvkdaab7kca7";
> +  src = fetchgit {
> +    url = "https://github.com/GuillaumeDesforges/osqp-python";
> +    rev = "770ecc3b96a94b30344cf3721a2e0771ef5c8259";
> +    # branch = "pr/update-version";
> +    fetchSubmodules = true;
> +    sha256 = "0rzx1sqdgih42wjyymilcm6hj5hihq3rnjacflmlr5i14wsjpric";

It comes from the fact that 0.6.1 had issues (that impacted the scikit-survival package) and that apparently they solved it on GitHub, but did not release the fixes. I was hoping that they'd do so (and release a 0.6.2). So it's not just a bump of the version that my PR gives, because it also carries the latest fixes from upstream.
