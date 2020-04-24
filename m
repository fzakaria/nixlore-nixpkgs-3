From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 24 Apr 2020 06:34:48 +0000
Message-ID: <84117.rc414329720@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc414226210@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc414226210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r414329720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +mkDerivation rec {
> +  pname = "yuzu-mainline";
> +  version = "unstable-2020-04-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "yuzu-emu";
> +    repo = "${pname}";

I would use something like

```suggestion
    repo = "yuzu-mainline"; # they use a separate repo for mainline “branch”
```

Not really a fan of re-using `pname` in `repo` since it does not often match the project name.
