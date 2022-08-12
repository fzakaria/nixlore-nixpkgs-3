From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Fri, 12 Aug 2022 12:21:42 +0000
Message-ID: <84115.rc944408895@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r944408895
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,73 @@
> [...]
> +        User = "langtool";
> +        Group = "langtool";
> +        Type = "simple";
> +        ExecStart = "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
> +        PrivateTmp = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateMounts = true;

Due to the hardening, it is not possible to just put a path into `settings` for e.g. pre-downloaded `languageModel`.

A solution should be to add a `StateDirectory` or to use `DynamicUser` (i.e. a less confined environment) to have a place for/access to these models.
`ReadOnlyPaths` **didn't** work for me with this config (Resulting in a `directory not found`):
```nix

  services.languageToolHttp = {
    enable = true;

    args = {
      port = 8081;
    };    
    
    settings = {
      fasttextBinary = "${pkgs.fasttext}/bin/fasttext";
      fasttextModel = "/var/lib/languagetool/lid.176.bin";

      # Approx. 10GB.
      # Data from:
      # https://languagetool.org/download/ngram-data/
      languageModel = "/var/lib/languagetool/languageModel";
      
      # Download all data here! Otherwise, it fails to start
      # Data from:
      # https://languagetool.org/download/word2vec/
      word2vecModel = "/var/lib/languagetool/word2vec";
      
      pipelinePrewarming = true;
      prometheusMonitoring = true;
      prometheusPort = 9301;
    };
  };

  systemd.services.languagetool-http.serviceConfig = {
    ReadOnlyPaths = [
      "/var/lib/languagetool/"
    ];
  };
  ```
