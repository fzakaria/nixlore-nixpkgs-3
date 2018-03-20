From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: add 2.1.0
Date: Tue, 20 Mar 2018 10:38:42 +0000
Message-ID: <36782.rc175719480@nixpkgs.nixlore.dev>
In-Reply-To: <36782.patch.78f50651f99e@nixpkgs.nixlore.dev>
References: <36782@nixpkgs.nixlore.dev> <36782.patch.78f50651f99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36782#discussion_r175719480
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -1,42 +1,56 @@
> [...]
> +        src = fetchFromGitHub {
> +          rev = "v${version}";
> +          owner = "prometheus";
> +          repo = "prometheus";
> +          inherit sha256;
> +        };
> +
> +        docheck = true;

This won't run your checks. It should be `doCheck`.
