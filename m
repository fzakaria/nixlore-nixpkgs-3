From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Added package libvmaf.
Date: Tue, 08 Oct 2019 05:59:42 +0000
Message-ID: <70692.rc332345750@nixpkgs.nixlore.dev>
In-Reply-To: <70692.patch.be35a5a852cb@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev> <70692.patch.be35a5a852cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692#discussion_r332345750
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "netflix";
> +    repo = "vmaf";
> +    rev = "v${version}";
> +    sha256="13ajbcidngjvgl0rr7l0mb43h651p5pqj3d1linrfk9c222b9fs3";
> +  };
> +

not a big deal, but i would also add multiple outputs
```
  outputs = [ "out" "dev" ];
```
cleans up the outputs a bit, but not by much
