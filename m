From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Thu, 23 Feb 2017 09:19:46 +0000
Message-ID: <23080.rc102669233@nixpkgs.nixlore.dev>
In-Reply-To: <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev> <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#discussion_r102669233
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  outputs = [ "out" ];
> +
> +  # Has no tests
> +  doCheck = false;
> +
> +  src = fetchgit {
> +    url = "git://github.com/linode/cli";
> +    rev = "8d475f3ff161b64dbe1aff167897974f92475a3c";

Please use the version as revision here: https://github.com/linode/cli/releases

```
  rev = "v${version}";
```
