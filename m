From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Fri, 24 Apr 2020 00:46:07 +0000
Message-ID: <81366.rc414217670@nixpkgs.nixlore.dev>
In-Reply-To: <81366.rc407180136@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev> <81366.rc407180136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#discussion_r414217670
X-GitHub-Login: peterhoeg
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

Do we really care about this? pykms can be given an absolute path to log to (or STDOUT which is what the the module currently is doing).
