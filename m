From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Thu, 18 Oct 2018 21:21:51 +0000
Message-ID: <48674.rc226470130@nixpkgs.nixlore.dev>
In-Reply-To: <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226470130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/MCFM/default.nix b/pkgs/applications/science/physics/MCFM/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir "$out"/share
> +    mv Bin/ "$out"/share/MCFM/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Monte Carlo for FeMtobarn processes";
> +    homepage = https://mcfm.fnal.gov;
> +    license = licenses.free;

Glancing at the website and the tarball, I do not see the license anywhere. “free” in licenses generally refers to freedom, not cost, and omitting license means the work is **unfree** [by default](https://en.wikipedia.org/wiki/Berne_Convention).
