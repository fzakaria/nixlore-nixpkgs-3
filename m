From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Fri, 20 Mar 2020 13:55:11 +0000
Message-ID: <82753.rc395651862@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc394339142@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc394339142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r395651862
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -0,0 +1,654 @@
> [...]
> +  user = "engelsystem";
> +  package = pkgs.engelsystem;
> +
> +  engelsystemConfig = pkgs.writeTextFile {
> +    name = "config.php";
> +    text = ''
> +      <?php
> +      return [

You mean to parse the json from the php? I'm not good enough in PHP to do that
