From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090: init at bff92c4
Date: Thu, 19 Oct 2017 01:54:40 +0000
Message-ID: <30559.rc145584862@nixpkgs.nixlore.dev>
In-Reply-To: <30559.patch.7d52814ba56b@nixpkgs.nixlore.dev>
References: <30559@nixpkgs.nixlore.dev> <30559.patch.7d52814ba56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30559#discussion_r145584862
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dump1090/default.nix b/pkgs/applications/misc/dump1090/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/share
> +    cp -vr public_html $out/share/dump1090
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple Mode S decoder for RTLSDR devices";
> +    homepage = https://github.com/MalcolmRobb/dump1090;
> +    license = licenses.bsd3;

Looks like `bsd2`:

https://github.com/MalcolmRobb/dump1090/blob/bff92c4ad772a0a8d433f788d39dae97e00e4dbe/dump1090.c#L3-L28
