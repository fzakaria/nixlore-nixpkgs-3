From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musly: init at unstable-2017-04-26
Date: Wed, 20 Mar 2019 16:06:20 +0000
Message-ID: <57389.rc267419897@nixpkgs.nixlore.dev>
In-Reply-To: <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev> <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389#discussion_r267419897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musly/default.nix b/pkgs/applications/audio/musly/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      No meta-data about the music piece is included in the similarity estimation.
> +      To use Musly in your application, have a look at the library documentation
> +      or try the command line application included in the package and start generating
> +      some automatic music playlists right away.
> +    '';
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ ggpeti ];
> +    platforms = with platforms; [ darwin linux ];

Try

```suggestion
    platforms = with platforms; darwin ++ linux;
```
