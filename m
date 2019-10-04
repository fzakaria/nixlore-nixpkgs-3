From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] beets: use new essentia package for absubmit plugin
Date: Fri, 04 Oct 2019 12:43:53 +0000
Message-ID: <70392.rc331481276@nixpkgs.nixlore.dev>
In-Reply-To: <70392.patch.c7da4dc81b13@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev> <70392.patch.c7da4dc81b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392#discussion_r331481276
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -191,6 +201,9 @@ in pythonPackages.buildPythonApplication rec {
>      ' beetsplug/replaygain.py
>      sed -i -e 's/if has_program.*bs1770gain.*:/if True:/' \
>        test/test_replaygain.py
> +  '' + optionalString enableAcousticbrainzSubmit ''
> +    # Replace the extractor's executable name searched in $PATH with the absolute path of the executable from the store
> +    sed -i -e s,streaming_extractor_music,${essentia}/bin/essentia_streaming_extractor_music,g beetsplug/absubmit.py

For consistency:

```suggestion
    sed -i -e 's,streaming_extractor_music,${essentia}/bin/essentia_streaming_extractor_music,g' beetsplug/absubmit.py
```
