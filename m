From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Thu, 11 Jul 2019 21:01:16 +0000
Message-ID: <64565.rc302740657@nixpkgs.nixlore.dev>
In-Reply-To: <64565.rc302726796@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.rc302726796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r302740657
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The Bible, King James Version";
> +    homepage = "https://github.com/LukeSmithxyz/${name}";

although better on the DRY principle, there's a lot of cases when im fixing package that i just want to be able to copy and paste where the thing is located.
