From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt-trim: Init at 2020-02-26
Date: Thu, 24 Sep 2020 04:49:13 +0000
Message-ID: <81110.rc494036649@nixpkgs.nixlore.dev>
In-Reply-To: <81110.rc385256233@nixpkgs.nixlore.dev>
References: <81110@nixpkgs.nixlore.dev> <81110.rc385256233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81110#discussion_r494036649
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt-trim/default.nix b/pkgs/applications/networking/mailreaders/mutt-trim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postFixup = ''
> +    patchShebangs $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "unclutter and normalize quoted text in an e-mail";
> +    # no license yet

Seems like we should open an issue for the lack of license upstream and reference the issue. Homepage could be https://github.com/Konfekt/mutt-trim
