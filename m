From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 18:29:29 +0000
Message-ID: <75328.rc355610769@nixpkgs.nixlore.dev>
In-Reply-To: <75328.rc355567787@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.rc355567787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355610769
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,213 @@
> [...]
> -          "$out"/lib/thunderbird*/libxul.so
> -    '';
> +  postConfigure = ''
> +    cd obj-*
> +  '';
> +
> +  makeFlags = lib.optionals enableOfficialBranding [
> +    "MOZILLA_OFFICIAL=1"

AFAIK the last comments were in [this thread](https://github.com/NixOS/nixpkgs/pull/36449); I'm not sure if that's sufficiently specific to enable it (I haven't seen any reactions to later pings).
