From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscroll: init at 2.19.2
Date: Thu, 17 Oct 2019 00:12:29 +0000
Message-ID: <71257.rc335762654@nixpkgs.nixlore.dev>
In-Reply-To: <71257.patch.cdd90df72842@nixpkgs.nixlore.dev>
References: <71257@nixpkgs.nixlore.dev> <71257.patch.cdd90df72842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71257#discussion_r335762654
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscroll/default.nix b/pkgs/development/python-modules/pyscroll/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "175d39rymnx3v3mcfjjkr1wv76nsl1s00z04nzsspklyk0ih2783";
> +  };
> +
> +  propagatedBuildInputs = [ pygame ];
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
