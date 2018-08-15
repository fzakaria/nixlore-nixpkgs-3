From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 11:31:59 +0000
Message-ID: <45055.rc210240883@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210235599@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210235599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210240883
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "slack-cli";
> +    rev = "v${version}";
> +    sha256 = "022yr3cpfg0v7cxi62zzk08vp0l3w851qpfh6amyfgjiynnfyddl";
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;

> fwiw

Yes that is because the distinction is relatively recent, many contributors aren't aware of it and it is not enforced in regular compilation (yet). But the right way to do it is to always put `makeWrapper` in `nativeBuildInputs`. Maybe some point in the future we will enforce the distinction for regular compilation.

For example when you want to compile for a raspberry pi on your regular x86 desktop, you will need a x86 version of `makeWrapper` but aarch versions of all the runtime dependencies.

> This wouldn't work.

Huh, I wonder how it works when it is in `buildInputs`. Anyways, that was a misunderstanding on my side. The way you do it currently is fine (except native vs. regular build inputs).
