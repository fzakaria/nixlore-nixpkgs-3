From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Sun, 22 Mar 2020 23:12:15 +0000
Message-ID: <82753.rc396156270@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc394339142@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc394339142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r396156270
X-GitHub-Login: aanderse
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

@Kloenk see https://github.com/NixOS/nixpkgs/blob/216cd6c5a30af9018d59556f549af9e1c50bdb0a/nixos/modules/services/web-apps/limesurvey.nix#L21
