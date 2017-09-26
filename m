From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 05:21:52 +0000
Message-ID: <29782.rc140959472@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140959472
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/N3/default.nix b/pkgs/applications/science/biology/N3/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/BIC-MNI/${pname}";
> +    description = "MRI non-uniformity correction for MINC files";
> +    maintainers = with maintainers; [ bcdarwin ];
> +    platforms = platforms.unix;
> +  };

I'm not sure what the exact license is, but it seems to be free software, so can you add a license field here? `license = licenses.free;`
