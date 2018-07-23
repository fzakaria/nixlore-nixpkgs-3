From: "trizinix" <trizinix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revelation: init at 0.4.14
Date: Mon, 23 Jul 2018 21:35:51 +0000
Message-ID: <44022.rc204561594@nixpkgs.nixlore.dev>
In-Reply-To: <44022.rc204546144@nixpkgs.nixlore.dev>
References: <44022@nixpkgs.nixlore.dev> <44022.rc204546144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44022#discussion_r204561594
X-GitHub-Login: trizinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cracklib/default.nix b/pkgs/development/python-modules/cracklib/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15ivsi7plmhyzgcyblqxsli42iyg0finhnf94dq3699vj10076b9";
> +  };
> +
> +  # No tests available
> +  doCheck = false;

The comment was wrong, it does have tests but they depend on a dictionary that is not included in the archive from pypi (probably because it is relatively big).
