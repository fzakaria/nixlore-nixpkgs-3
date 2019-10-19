From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 15:33:04 +0000
Message-ID: <71389.rc336741861@nixpkgs.nixlore.dev>
In-Reply-To: <71389.r304218598@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.r304218598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r336741861
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-berry/default.nix b/pkgs/development/python-modules/stups-berry/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "1qk15wligwzxfappajiby682np0ndvn0zvgq0b0lsn71adw82x2j";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "STUPS-related agent to retrieve application credentials.";
> +    homepage = "https://github.com/zalando-stups/berry";
> +    license = licenses.apl2;
> +    maintainers = [ maintainers.mschuwalow ];

please add an entry into `maintainers/maintainer-list.nix`, and add that commit before the other packages, or else it will fail to evaluate at certain points in time
