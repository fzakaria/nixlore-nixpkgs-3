From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Fix dark theme
Date: Sat, 20 Jul 2019 12:57:38 +0000
Message-ID: <65156.rc305579498@nixpkgs.nixlore.dev>
In-Reply-To: <65156.rc305579172@nixpkgs.nixlore.dev>
References: <65156@nixpkgs.nixlore.dev> <65156.rc305579172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65156#discussion_r305579498
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -94,16 +94,14 @@ in stdenv.mkDerivation {
> [...]
> +    var fs = require('fs');
>      document.addEventListener('DOMContentLoaded', function() {
>      let tt__customCss = ".menu ul li a:not(.inline_menu_link) {color: #fff !important;}"
> -    $.ajax({
> -        url: '${theme}/theme.css',
> -        success: function(css) {
> +      fs.readFile('${theme}/theme.css', 'utf8', function(err, css) {
>              \$("<style></style>").appendTo('head').html(css + tt__customCss);

it is properly indented, original one was not. I left it like that to minimize diff surface to avoid any future conflicts (just to get this in faster)
