From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: disable auto updates using distribution policies.
Date: Tue, 25 Sep 2018 20:30:44 +0000
Message-ID: <47357.rc220344096@nixpkgs.nixlore.dev>
In-Reply-To: <47357.patch.ba2fe3c9a626@nixpkgs.nixlore.dev>
References: <47357@nixpkgs.nixlore.dev> <47357.patch.ba2fe3c9a626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47357#discussion_r220344096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -69,6 +70,14 @@ let
>  
>    systemLocale = config.i18n.defaultLocale or "en-US";
>  
> +  policiesJson = writeText "no-update-firefox-policy.json" ''
> +  {

Maybe use `builtins.toJSON` to ensure well-formedness?
