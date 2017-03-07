From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: init at 2.1.0
Date: Tue, 07 Mar 2017 02:42:25 +0000
Message-ID: <23459.c284604221@nixpkgs.nixlore.dev>
In-Reply-To: <23459@nixpkgs.nixlore.dev>
References: <23459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23459#issuecomment-284604221
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is what I meant to say :)
On Mon, Mar 6, 2017 at 9:35 PM Franz Pletz <notifications@github.com> wrote:

> *@fpletz* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/version-management/gitkraken/default.nix
> <https://github.com/NixOS/nixpkgs/pull/23459#discussion_r104576744>:
>
> > +    mkdir -p "$out/opt/gitkraken"
> +    cp -r ./* "$out/opt/gitkraken"
> +    fixupPhase
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +             --set-rpath "$libPath:$out/opt/gitkraken" "$out/opt/gitkraken/gitkraken"
> +    wrapProgram $out/opt/gitkraken/gitkraken \
> +      --prefix LD_PRELOAD : "${stdenv.lib.makeLibraryPath [ curl ]}/libcurl.so.4" \
> +      --prefix LD_PRELOAD : "${stdenv.lib.makeLibraryPath [ libgnome_keyring ]}/libgnome-keyring.so.0"
> +    mkdir "$out/bin"
> +    ln -s "$out/opt/gitkraken/gitkraken" "$out/bin/gitkraken"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.gitkraken.com/;
> +    description = "The downright luxurious and most popular Git client for Windows, Mac & Linux";
> +    license = licenses.unfreeRedistributable;
>
> It's actually the other way round. This would allow us to distribute the
> binaries.
>
> But their EULA <https://www.gitkraken.com/eula> states distribution is
> prohibited, so this should be licenses.unfree.
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/23459#discussion_r104576744>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrH16vCbbKixFr2R1Vyn2qfzg_i74ks5rjMJigaJpZM4MSwsW>
> .
>
