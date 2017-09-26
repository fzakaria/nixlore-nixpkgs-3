From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 06:00:17 +0000
Message-ID: <29782.rc140963387@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140963387
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/minc-widgets/default.nix b/pkgs/applications/science/biology/minc-widgets/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/BIC-MNI/${pname}";
> +    description = "Collection of Perl and shell scripts for processing MINC files";
> +    maintainers = with maintainers; [ bcdarwin ];
> +    platforms = platforms.unix;
> +  };

For these widgets, ecat2hdf5, mincanon and volunfold seem to have no license or copyright information with them. (And otherwise there seems to no general license information for the whole repository.) So in this case they should default to `licenses.unfree`. All the other widgets seem to have that same free software license as with the previous packages. However, and I'm no lawyer, but to stay safe I think we should default to a `licenses.unfree` for the entire package, just because those aforementioned 3 widgets are nonfree. So put `license = licenses.unfree;`. :+1:
