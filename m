From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 19:17:56 +0000
Message-ID: <75328.rc355634307@nixpkgs.nixlore.dev>
In-Reply-To: <75328.rc355568342@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.rc355568342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355634307
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,213 @@
> [...]
> +      # https://github.com/NixOS/nixpkgs/pull/61980
> +      --set SNAP_NAME "thunderbird"
> +    )
> +  '';
> +
> +  postFixup = ''
> +    local xul="$out/lib/thunderbird/libxul.so"
> +    patchelf --set-rpath "${libnotify}/lib:$(patchelf --print-rpath $xul)" $xul

Added FIXME
