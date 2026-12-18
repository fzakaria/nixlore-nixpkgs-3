From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Fri, 18 Dec 2026 12:50:22 +0000
Message-ID: <583340.rc4977591846@nixpkgs.nixlore.dev>
In-Reply-To: <583340.rc4976188520@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.rc4976188520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4977591846
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix b/modules/generic/pkgs/by-name/gh/ghostunnel/commands/ghostunnel.nix
> @@ -0,0 +1,116 @@
> [...]
> +    ;
> +in
> +{
> +  imports = [
> +    # Not `lib.genericModules`: the `lib` module argument may come from a
> +    # different Nixpkgs version than this file.
> +    ../../../../../../../lib/modules/generic/assertions.nix
> +    (lib.modules.importApply ../../../../../../../lib/modules/generic/command-line.nix {

i feel ya.
in retrospect, i got some mixed feelings on this as well.
the underlying question here perhaps is which version the user intended to follow here - and frankly, i'm not sure we really have a good way to do that.
i guess we can probably settle for having it just use lib for now.
