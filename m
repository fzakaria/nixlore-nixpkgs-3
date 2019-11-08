From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: init at 0.15.0
Date: Fri, 08 Nov 2019 19:40:00 +0000
Message-ID: <73043.rc344336802@nixpkgs.nixlore.dev>
In-Reply-To: <73043.patch.0c8d0f9bebf4@nixpkgs.nixlore.dev>
References: <73043@nixpkgs.nixlore.dev> <73043.patch.0c8d0f9bebf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73043#discussion_r344336802
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "open-policy-agent";
> +  version = "v0.9.2";
> +
> +  goPackagePath = "github.com/open-policy-agent/opa";
> +  src = fetchFromGitHub {
> +    owner = "open-policy-agent";
> +    repo = "opa";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
