From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 17 Mar 2020 10:02:13 +0000
Message-ID: <82753.rc393564592@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc393454125@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc393454125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r393564592
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/engelsystem/default.nix b/pkgs/servers/web-apps/engelsystem/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "engelsystem";
> +  version = "3.1.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/engelsystem/engelsystem/releases/download/v3.1.0/engelsystem-v3.1.0.zip";
> +    sha256 = "01wra7li7n5kn1l6xkrmw4vlvvyqh089zs43qzn98hj0mw8gw7ai";
> +    extraPostFetch = "chmod -R a-w $out";

that refuses to evaluate becaus of suspicious ownership or permission
