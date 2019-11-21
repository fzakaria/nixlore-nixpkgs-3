From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Thu, 21 Nov 2019 17:16:03 +0000
Message-ID: <71389.rc349214783@nixpkgs.nixlore.dev>
In-Reply-To: <71389.patch.95a88e204484@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.patch.95a88e204484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r349214783
X-GitHub-Login: jonringer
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

do you mind using
```suggestion
      url = https://github.com/zalando-stups/zign/commit/50140720211e547b0e59f7ddb39a732f0cc73ad7.patch;
```
if they have revisions (for some reason), then the hash will change
