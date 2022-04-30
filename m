From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Sat, 30 Apr 2022 11:21:39 +0000
Message-ID: <84115.rc862344850@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r862344850
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.languageToolHttp.args = {
> +      allow-origin = mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
> +      config = builtins.toString (format.generate "LanguageTool.cfg" cfg.settings);
> +    };
> +    systemd.services.languagetool-http = {

This service isn't complete. It doesn't specify a description, user, group, working directory, or a number of other possible values this would benefit from. If you're having trouble you could take inspiration from here: https://github.com/languagetool-org/languagetool/blob/1e740fc3eed858e43ef218bb209b3f055ec0d9d0/languagetool-rpm-package/src/main/resources/templates/languagetool.service.template

Additionally, in NixOS land you get big bonus points for utilizing `systemd` hardening mechanisms. This appears to be a straight forward `java` web application so I'm guessing you could tighten this up pretty hard.
