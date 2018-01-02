From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve Tiny Tiny RSS service
Date: Tue, 02 Jan 2018 20:39:17 +0000
Message-ID: <33347.c354869558@nixpkgs.nixlore.dev>
In-Reply-To: <33347@nixpkgs.nixlore.dev>
References: <33347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33347#issuecomment-354869558
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I upgraded nixos on my server few monthes ago and got tt-rss broken too. There were problems with php configuration and wrong interpretation of exit codes in `preStart` script. Unfortunately, I manually fixed the second part and later forgot what I did.
As for php/nginx config, mine looks now like this:
```
services.nginx.virtualHosts = mkIf (cfg.virtualHost != null) {
  "${cfg.virtualHost}" = {
    root = "${cfg.root}";

    locations."/" = {
      index = "index.php";
    };

    locations."~ [^/]\.php(/|$)" = {
      extraConfig = ''
        fastcgi_split_path_info ^(.+?\.php)(/.*)$;

        if (!-f $document_root$fastcgi_script_name) {
            return 404;
        }

        # Mitigate https://httpoxy.org/ vulnerabilities
        fastcgi_param HTTP_PROXY "";

        fastcgi_pass unix:${phpfpmSocketName};
        fastcgi_index index.php;

        include ${pkgs.nginx}/conf/fastcgi_params;
        fastcgi_param PATH_INFO       $fastcgi_path_info;
        fastcgi_param PATH_TRANSLATED $document_root$fastcgi_path_info;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        fastcgi_param HTTP_PROXY "";
      '';
    };
  };
};
```
As far as I remember, I got blank web page and no information in logs. Turned out, the problem was in php-variables.
However, some people told me, that they haven't encountered any problems during setting up tt-rss.
I had not enough time to reproduce, prepare patch and test this, so if you find this useful, feel free to include in your PR :)
