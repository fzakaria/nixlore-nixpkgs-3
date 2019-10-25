From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-checkup: init at 0.2.0
Date: Fri, 25 Oct 2019 01:24:50 +0000
Message-ID: <71919.rc338853798@nixpkgs.nixlore.dev>
In-Reply-To: <71919.rc338853289@nixpkgs.nixlore.dev>
References: <71919@nixpkgs.nixlore.dev> <71919.rc338853289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71919#discussion_r338853798
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/checkup.nix b/pkgs/tools/security/pass/extensions/checkup.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "etu";
> +    repo = "pass-checkup";
> +    rev = version;
> +    sha256 = "17fyf8zj535fg43yddjww1jhxfb3nbdkn622wjxaai2nf46jzh7y";
> +  };
> +
> +  buildInputs = [ coreutils curl findutils gnugrep gnused ];

still doesn't seem like that happens:

```
[nix-shell:~/.cache/nix-review/pr-71919]$ nix-shell --pure -p "with import ./nixpkgs {}; pass.withExtensions(ext:[ passExtensions.pass-checkup])"

[nix-shell:~/.cache/nix-review/pr-71919]$ curl --help
The program ‘curl’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.curl
  nix-env -iA nixos.curlFull
```
