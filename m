From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Wed, 25 Mar 2020 15:05:06 +0000
Message-ID: <82939.rc397927346@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc397915873@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc397915873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r397927346
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
> @@ -1,61 +1,142 @@
> [...]
> +    mkdir -p $out/share/applications
> +    cp linphone.desktop $out/share/applications/
> +    cp -r ../assets/icons $out/share/
> +    mkdir -p $out/share/belr/grammars
> +    cp -r ${belcard}/share/belr/grammars/* $out/share/belr/grammars/
> +    cp -r ${liblinphone}/share/belr/grammars/* $out/share/belr/grammars/
> +    mkdir -p $out/share/linphone
> +    cp -r ${liblinphone}/share/linphone/* $out/share/linphone/

Well, the number of symlinks needed is low and symlinks are reasonably cheap — I think it is pretty hard to actually have a problem because of that.
