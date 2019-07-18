From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Generalize theming
Date: Thu, 18 Jul 2019 15:31:45 +0000
Message-ID: <61328.rc304982540@nixpkgs.nixlore.dev>
In-Reply-To: <61328.rc304978799@nixpkgs.nixlore.dev>
References: <61328@nixpkgs.nixlore.dev> <61328.rc304978799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61328#discussion_r304982540
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -94,12 +92,12 @@ in stdenv.mkDerivation {
> [...]
> -  '' + stdenv.lib.optionalString darkMode ''
> +  '' + stdenv.lib.optionalString (theme != null) ''
>      cat <<EOF >> $out/lib/slack/resources/app.asar.unpacked/src/static/ssb-interop.js
>      document.addEventListener('DOMContentLoaded', function() {
>      let tt__customCss = ".menu ul li a:not(.inline_menu_link) {color: #fff !important;}"
>      $.ajax({
> -        url: '${darkModeCssUrl}',
> +        url: '${theme}/theme.css',

Also since url now has postfix of `/theme.css` always I would be unable to pass my own custom URL as a workaround sadly. :(
