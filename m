From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Wed, 25 Mar 2020 15:05:47 +0000
Message-ID: <82939.rc397927894@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc397915873@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc397915873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r397927894
X-GitHub-Login: jluttine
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

Hmm.. Or does the symlinking actually work? belcard and liblinphone are build inputs so maybe they are installed only when building but not if you download binary from nix cache? Then, symlinking wouldn't work because those packages aren't in nix store..
