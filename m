From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Tue, 23 Apr 2019 10:56:09 +0000
Message-ID: <60019.rc277621294@nixpkgs.nixlore.dev>
In-Reply-To: <60019.rc277523519@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev> <60019.rc277523519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#discussion_r277621294
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -4,32 +4,34 @@ with lib;
> [...]
>    cfg = config.services.nzbget;
> -  dataDir = builtins.dirOf cfg.configFile;
> -in {
> -  options = {
> -    services.nzbget = {
> -      enable = mkEnableOption "NZBGet";
> +  pkg = pkgs.nzbget;
> +  stateDir = "/var/lib/nzbget";

EDIT: After reviewing what I wrote here I realize my wording was pretty horrible toward @etu. This was entirely uninentional of me and I have apologized over e-mail for my careless choice of words. I have rewritten my comment as follows:

---

@etu Through my recent work on #56265 I've come to learn of the problems associated with having a `dataDir`/`stateDir` option in a NixOS module. NixOS is very powerful when it comes to writing systemd service files, compared to most other Linux distributions, and this has allowed the developers to create neat abstractions like the `dataDir` option ... something other distributions can't do with their systemd services the same way we do. Since other Linux distributions don't have the ability to easily create abstractions like this it is pretty standard to have a state directory hard coded to something like `/var/lib/program_name`, and systemd has has reflected this in its design. By providing a `dataDir`/`stateDir` option in NixOS when it isn't *really* necessary we forfeit all the great features systemd gives us for free.

I really think the benefits systemd provides when you stick to a hard coded `/var/lib/program_name` state directory outweigh the loss in flexibility and I hope the points mentioned in the link @flokli provided have possibly convinced you of the same. I also hope I can convince NixOS module reviewers to question whether new module PRs they review that include a `dataDir` option actually require that flexibility or not.

If you feel like the points @flokli and [I](https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267738399) have mentioned are valid would you be satisfied enough to accept the removal of this option from the `nzbget` module as reasonable?
