From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Mon, 06 May 2019 20:50:51 +0000
Message-ID: <60747.rc281354770@nixpkgs.nixlore.dev>
In-Reply-To: <60747.r234189920@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev> <60747.r234189920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r281354770
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/chatterino2/default.nix b/pkgs/applications/networking/irc/chatterino2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  Chatterino is a chat client for Twitch chat. It aims to be an
> +  improved/extended version of the Twitch web chat. Chatterino 2 is
> +  the second installment of the Twitch chat client series
> +  "Chatterino".
> +  '';
> +    homepage = "https://github.com/fourtf/chatterino2";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];

There was no mention of  64 bit only support in the README and reviewing the `.pro` makes me think you could use `platforms.unix` here instead.
