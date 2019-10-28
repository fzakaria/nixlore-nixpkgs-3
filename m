From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] svaba: init at 1.1.0
Date: Mon, 28 Oct 2019 10:54:07 +0000
Message-ID: <71000.rc339502453@nixpkgs.nixlore.dev>
In-Reply-To: <71000.r307767902@nixpkgs.nixlore.dev>
References: <71000@nixpkgs.nixlore.dev> <71000.r307767902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71000#discussion_r339502453
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/svaba/default.nix b/pkgs/applications/science/biology/svaba/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.1.0";
> +  pname = "svaba";
> +
> +  src = fetchFromGitHub {
> +    owner = "walaj";
> +    repo = "svaba";
> +    rev = "d12cf224f7a488b913eabbcf54a215e17238032c";

```suggestion
    rev = "${version}";
```
