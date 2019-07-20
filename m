From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Fix dark theme
Date: Sat, 20 Jul 2019 12:49:05 +0000
Message-ID: <65156.rc305579172@nixpkgs.nixlore.dev>
In-Reply-To: <65156.patch.909d2c42f2c1@nixpkgs.nixlore.dev>
References: <65156@nixpkgs.nixlore.dev> <65156.patch.909d2c42f2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65156#discussion_r305579172
X-GitHub-Login: angristan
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

Make sure to properly re-indent :slightly_smiling_face:
