From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Improvements for Prosody
Date: Wed, 01 Nov 2017 02:16:07 +0000
Message-ID: <31006.rc148170044@nixpkgs.nixlore.dev>
In-Reply-To: <31006.patch.1898496be744@nixpkgs.nixlore.dev>
References: <31006@nixpkgs.nixlore.dev> <31006.patch.1898496be744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31006#discussion_r148170044
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -1,6 +1,10 @@
> [...]
> +, withLibevent ? true, luaevent ? null
> +, withZlib ? true, luazlib ? null
> +, withDBI ? true, luadbi ? null
> +, withExtraLibs ? [ ]
> +, withCommunityModules ? [ ] }:
>  
>  assert withLibevent -> luaevent != null;
>  assert withZlib -> luazlib != null;

You should add assertions for the new optional features. `withExtraLibs` should probably be removed.
