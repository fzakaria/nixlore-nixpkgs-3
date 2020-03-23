From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Mon, 23 Mar 2020 18:32:57 +0000
Message-ID: <82410.rc396670831@nixpkgs.nixlore.dev>
In-Reply-To: <82410.rc394560538@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.rc394560538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r396670831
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

It is here: https://github.com/oxfordcontrol/osqp-python/pull/42

They will "release a new minor version soon". (https://github.com/oxfordcontrol/osqp-python/pull/42#issuecomment-602060826)
