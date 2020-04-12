From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Sun, 12 Apr 2020 11:22:20 +0000
Message-ID: <81366.rc407184033@nixpkgs.nixlore.dev>
In-Reply-To: <81366.rc407180136@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev> <81366.rc407180136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#discussion_r407184033
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -29,6 +29,29 @@ let
> [...]
> +    (builtins.toFile "log-to-current-directory-by-default.patch" ''
> +# By default, create log files in current directory.
> +--- ../original/py-kms/pykms_Client.py
> ++++ py-kms/pykms_Client.py
> +@@ -48,5 +48,5 @@
> +                     'choi' : ["CRITICAL", "ERROR", "WARNING", "INFO", "DEBUG", "MINI"]},
> +         'lfile' : {'help' : 'Use this option to set an output log file. The default is \"pykms_logclient.log\" or type \"STDOUT\" to view log info on stdout.',
> +-                   'def' : os.path.dirname(os.path.abspath( __file__ )) + "/pykms_logclient.log", 'des' : "logfile"},

Well, creating the log file in the executable's directory seems to be a deliberate decision made upstream. I don't think I'm willing to debate it with them.
