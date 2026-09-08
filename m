From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 14:59:26 +0000
Message-ID: <429780.rc3959275701@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.5aa5a7589799@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.5aa5a7589799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959275701
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908145926.NbZ6lWETcmjQjXA5vVVE5oNpPQNQy67Ql5ve4HplpHQ@z>

> diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "webishdev";
> +    repo = "fail2ban-dashboard";
> +    tag = "v${version}";
> +    hash = "sha256-MQ0gPdMcdPDtXMOULLZ1cU8HuDioGi47wmcZ2/iClug=";
> +  };
> +
> +  vendorHash = "sha256-HYCr0tZebhBE7jTB/ec1JZr4dT1WUsCjpdXN97r1Jes=";
> +

```suggestion

  ldflags = [
    "-s"
    "-X main.Version=${version}"
  ];

```
