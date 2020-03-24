From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 24 Mar 2020 10:13:02 +0000
Message-ID: <82753.rc397038542@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc394339142@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc394339142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r397038542
X-GitHub-Login: ghost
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

I built something like this in my branch feature/engelsystem2, feel free to adapt the changes and include them here. I also used utils.genJqSecretsReplacementSnippet to add in the secrets.
