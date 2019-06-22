From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elixir_1_9: init at 1.9.0
Date: Sat, 22 Jun 2019 20:02:52 +0000
Message-ID: <63606.rc296455962@nixpkgs.nixlore.dev>
In-Reply-To: <63606.rc296453559@nixpkgs.nixlore.dev>
References: <63606@nixpkgs.nixlore.dev> <63606.rc296453559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63606#discussion_r296455962
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -22,10 +22,8 @@ in
>  
>      buildInputs = [ erlang rebar makeWrapper ];
>  
> -    LOCALE_ARCHIVE = stdenv.lib.optionalString stdenv.isLinux

I have tried reproducing the problem in #30047 and the problem is gone. This change LGTM
