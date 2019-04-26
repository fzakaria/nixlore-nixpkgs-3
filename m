From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 26 Apr 2019 17:23:24 +0000
Message-ID: <60151.rc279036351@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r279036351
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,62 @@
> [...]
> +      after = [ "network.target" "matrix-synapse.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "mautrix-telegram";
> +        ExecStart = ''
> +          ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c "${configFile}/config.yaml"

I try to merge your pull request but I've a problem during the generation of the database :
```
Traceback (most recent call last):
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/bin/.alembic-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/lib/python3.7/site-packages/alembic/config.py", line 527, in main                                                      
    CommandLine(prog=prog).main(argv=argv)
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/lib/python3.7/site-packages/alembic/config.py", line 521, in main                                                      
    self.run_cmd(cfg, options)
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/lib/python3.7/site-packages/alembic/config.py", line 501, in run_cmd                                                   
    **dict((k, getattr(options, k, None)) for k in kwarg)
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/lib/python3.7/site-packages/alembic/command.py", line 276, in upgrade                                                  
    script.run_env()
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/lib/python3.7/site-packages/alembic/script/base.py", line 475, in run_env                                              
    util.load_python_file(self.dir, "env.py")
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/lib/python3.7/site-packages/alembic/util/pyfiles.py", line 90, in load_python_file                                     
    module = load_module_py(module_id, path)
  File "/nix/store/2z280p610w8yn9ypsngk2xzpgi54hl6b-python3.7-alembic-1.0.7/lib/python3.7/site-packages/alembic/util/compat.py", line 156, in load_module_py                                       
    spec.loader.exec_module(module)
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "alembic/env.py", line 10, in <module>
    from mautrix_telegram.base import Base
ModuleNotFoundError: No module named 'mautrix_telegram.base'
```
