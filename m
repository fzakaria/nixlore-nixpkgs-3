From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: init at 0.97-0 [20.03 backport]
Date: Mon, 23 Mar 2020 18:13:16 +0000
Message-ID: <82827.rc396656916@nixpkgs.nixlore.dev>
In-Reply-To: <82827.patch.752d9766a18b@nixpkgs.nixlore.dev>
References: <82827@nixpkgs.nixlore.dev> <82827.patch.752d9766a18b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82827#discussion_r396656916
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "tailscale";
> +  version = "v0.97";
> +
> +  src = fetchFromGitHub {
> +    owner = "tailscale";
> +    repo = "tailscale";
> +    rev = "v0.97";

```suggestion
  version = "0.97";

  src = fetchFromGitHub {
    owner = "tailscale";
    repo = "tailscale";
    rev = "v${version}";
```

nixpkgs manual says version shouldn't have that character in it.
Not sure if this commit is on master yet or not?
