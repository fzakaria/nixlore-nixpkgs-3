From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Wed, 18 Mar 2020 13:19:41 +0000
Message-ID: <82753.rc394339142@nixpkgs.nixlore.dev>
In-Reply-To: <82753.patch.fc4d6f4215b5@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.patch.fc4d6f4215b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r394339142
X-GitHub-Login: Mic92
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

Do you think we could just parse in json? That would be a lot easier to generate and has less problems with escaping. Also this would allow to have settings set without having an explicit option.
