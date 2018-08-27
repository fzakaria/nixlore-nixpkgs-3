From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 09:58:53 +0000
Message-ID: <45638.rc212925625@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc212812399@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc212812399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r212925625
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "https://github.com/ar-/incron/archive/0.5.12.tar.gz";
> +    sha256 = "14cgsfyl43pd86wy40m1xwr7ww023n2jyks66ngybz5s4gbhps6c";
> +  };
> +
> +  patchPhase = ''
> +    sed -i "s|PREFIX = /usr/local|PREFIX = $out|g" Makefile
> +    sed -i "s|/bin/bash|${bash}/bin/bash|g" usertable.cpp
> +    sed -i "s|/usr/local/bin:/usr/bin:/bin:/usr/X11R6/bin|/run/current-system/sw/bin|g" usertable.cpp

Yes, this might be a case of conflicting logic especially with NixOS.

The path you added adds in the system profile, but not the user's profile, which is what seems like what incron should really be doing (or possibly both of them.) I'm not really sure how to do this in a sensible way aside from using `~/.nix-profile/bin` on PATH as well. I feel like it isn't correct to try to reconstruct the user's PATH by manually adding these things onto it. After all, that's what the normal login process would take care of, so I guess I don't have any terribly good ideas on how to deal with the assumptions in this program.
