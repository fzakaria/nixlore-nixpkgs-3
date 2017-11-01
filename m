From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Improvements for Prosody
Date: Wed, 01 Nov 2017 12:38:26 +0000
Message-ID: <31006.rc148248945@nixpkgs.nixlore.dev>
In-Reply-To: <31006.rc148170044@nixpkgs.nixlore.dev>
References: <31006@nixpkgs.nixlore.dev> <31006.rc148170044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31006#discussion_r148248945
X-GitHub-Login: florianjacob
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

Good catch, thank you. I added an assert for `withDBI` now, which is the only new feature which needs one, I think.

Regarding `withExtraLibs`, I now reconstructed its intention: Some community modules have additional dependencies not stated in the package, like luapam or lualdap, which can be injected via `withExtraLibs = [ luapam ]` when `withCommunityModules = [ auth_pam ]` was added. I added a comment to withExtraLibs now.

@orivej Or is there another way to add those extra dependencies when configuring the package, can you do the same with overrideAttrs or something? (I don't know, never needed that so far.) Then I'm quite sure it can be removed.
