From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Fri, 18 Oct 2019 17:37:52 +0000
Message-ID: <71291.rc336601099@nixpkgs.nixlore.dev>
In-Reply-To: <71291.patch.38e84151e04f@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.patch.38e84151e04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r336601099
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -40,7 +71,15 @@ python3Packages.buildPythonApplication rec {
>      done
>    '';
>  
> -  doCheck = !stdenv.isDarwin; # On Hydra Darwin tests fail with "Too many open files".
> +  # tests currently time out, because they're trying to do network access
> +  # Upstream issue: https://github.com/certbot/certbot/issues/7450
> +  doCheck = false

```suggestion
  doCheck = false;
```
