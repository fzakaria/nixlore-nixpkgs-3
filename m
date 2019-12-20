From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 12:25:49 +0000
Message-ID: <76063.rc360351889@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360351889
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,225 @@
> [...]
> +          This is done to maintain drop-in compatibility with the xautolock module
> +          for folks that already have xautolock set up the way they like it.
> +          If you don't have an existing xautolock config, you may prefer the
> +          simplicity of xidlehook's one-list-of-timers interface.
> +       '';
> +        example = [
> +          # This is upstream's example: Dim the screen after 60 seconds, undim if user becomes active
> +          {

You need to wrap this whole example in `literalExample '' ... ''` for it to show up nicely in the manual
