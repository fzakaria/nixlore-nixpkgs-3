From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 12 Jan 2018 13:32:14 +0000
Message-ID: <32712.rc161221825@nixpkgs.nixlore.dev>
In-Reply-To: <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev> <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#discussion_r161221825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.4.3";
> +  gitcommit = "9211198";
> +
> +  src = fetchgit {
> +    url = "https://github.com/theupdateframework/notary";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1max6rgangmw892l8zpijhx5bj9zllqim457k1dq7vf1mzybihr6";
> +    leaveDotGit = true;

```
output path '/nix/store/g0x3f272dhwns82v2ygaa3w72y2gbhkp-notary' has r:sha256 hash '1j75973a6vciwcrqxbzvk6smr5s502dsa43723g3k9f33nz8lyhz' when '1max6rgangmw892l8zpijhx5bj9zllqim457k1dq7vf1mzybihr6' was expected
```
Looks like the checksum of `fetchgit` changed or my systems creates a different one then yours.
Can we get rid of `leaveDotGit`?
