From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smimesign: init at v0.0.13
Date: Thu, 04 Jul 2019 00:40:49 +0000
Message-ID: <64163.rc300195709@nixpkgs.nixlore.dev>
In-Reply-To: <64163.patch.de9bf557748b@nixpkgs.nixlore.dev>
References: <64163@nixpkgs.nixlore.dev> <64163.patch.de9bf557748b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64163#discussion_r300195709
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/smimesign/default.nix b/pkgs/os-specific/darwin/smimesign/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  modSha256 = "1k3gnjzblfk14y19zhlvwysx045nbw0xr5nngh7zj1wcqxhhm206";
> +
> +  buildFlagsArray = "-ldflags=-X main.versionString=${version}";
> +
> +  meta = with lib; {
> +    description = ''
> +      An S/MIME signing utility for macOS and Windows that is compatible with Git.
> +    '';

Can you put the description within double quotes without newlines? Please use `longDescription` if you need to include more details. Unsure if the newline here has implications, but I'd rather have it consistent with the rest of the derivations.
