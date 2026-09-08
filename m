From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 14:58:55 +0000
Message-ID: <429780.rc3959270284@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.5aa5a7589799@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.5aa5a7589799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959270284
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908145855.oz6hJN766ftTSV2rflOW6q-uOm23UWT6wTkPlZRAjYI@z>

> diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildGo125Module,
> +  fetchFromGitHub,
> +  nixosTests,
> +}:
> +
> +buildGo125Module rec {
> +  pname = "fail2ban-dashboard";
> +  version = "0.6.5";

This may be bumped all the way to v0.11.2 and use a newer version of the `buildGo*Module` function
