From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] react-native-debugger: init at 0.7.18
Date: Mon, 02 Apr 2018 17:37:37 +0000
Message-ID: <38327.rc178599166@nixpkgs.nixlore.dev>
In-Reply-To: <38327.rc178528295@nixpkgs.nixlore.dev>
References: <38327@nixpkgs.nixlore.dev> <38327.rc178528295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38327#discussion_r178599166
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  buildCommand = ''
> +    shopt -s extglob
> +    mkdir -p $out
> +    unzip $src -d $out
> +
> +    mkdir $out/{lib,bin,share}
> +    mv $out/lib{node,ffmpeg}.so $out/lib

No, unfortunately not. This is a package I currently need for some projects and I wanted to file a patch with the expression I originally added to my personal overlay.
The thing is, building from source would require way more effort ATM as we would some kind of builder for electron apps first and regarding such a feature there are currently pending discussions in #26698, #17073 and this project: https://github.com/NixOS/nixpkgs/projects/6
As I don't think I'm sufficiently qualified for this job (and I don't think that I'll have enough time in the next months) I didn't work on this, however I'd rewrite the expression in case we have such a feature.
