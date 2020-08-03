From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan: init at unstable-2020-01-16
Date: Mon, 03 Aug 2020 17:57:04 +0000
Message-ID: <78998.rc464573206@nixpkgs.nixlore.dev>
In-Reply-To: <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
References: <78998@nixpkgs.nixlore.dev> <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78998#discussion_r464573206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --set PERL5LIB "$out/share"
> +    wrapProgram $out/bin/QuickScan \
> +      --set PERL5LIB "$out/share:${with perlPackages; makePerlPath [ Tk ]}"
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "Linux configuration checker for systems to be used for real-time audio";
> +    homepage = "https://github.com/raboof/realtimeconfigquickscan";
> +    license = licenses.gpl2;

Looks like this should be `gpl2Plus`:

https://github.com/raboof/realtimeconfigquickscan/blob/4697ba093d43d512b74a73b89531cb8c5adaa274/Check.pm#L5-L8
