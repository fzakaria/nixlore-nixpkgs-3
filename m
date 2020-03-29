From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyter_core: fix search path
Date: Sun, 29 Mar 2020 14:25:48 +0000
Message-ID: <83619.c605644587@nixpkgs.nixlore.dev>
In-Reply-To: <83619@nixpkgs.nixlore.dev>
References: <83619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83619#issuecomment-605644587
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it should be upstreamed since I'm not sure if this just because of a unique use case I had.

I had this when attempting to launch a Jupyter server through the vscode python extension (direnv and lorri mix to get the python linked into the folder)
```
Starting Jupyter from /nix/store/bsyb9kxanycs1zp6jrna07dmag7c8k6h-python3-3.7.6-env/bin/python3.7 with command line --no-browser --notebook-dir=/tmp/74698225-c878-48ca-a804-6c27cad9c517 --config=/tmp/74698225-c878-48ca-a804-6c27cad9c517/jupyter_notebook_config.py --NotebookApp.iopub_data_rate_limit=10000000000.0
Traceback (most recent call last):
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/runpy.py", line 193, in _run_module_as_main
    "__main__", mod_spec)
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/nix/store/bsyb9kxanycs1zp6jrna07dmag7c8k6h-python3-3.7.6-env/lib/python3.7/site-packages/jupyter.py", line 4, in <module>
    main()
  File "/nix/store/bsyb9kxanycs1zp6jrna07dmag7c8k6h-python3-3.7.6-env/lib/python3.7/site-packages/jupyter_core/command.py", line 247, in main
    command = _jupyter_abspath(subcommand)
  File "/nix/store/bsyb9kxanycs1zp6jrna07dmag7c8k6h-python3-3.7.6-env/lib/python3.7/site-packages/jupyter_core/command.py", line 134, in _jupyter_abspath
    'Jupyter command `{}` not found.'.format(jupyter_subcommand)
Exception: Jupyter command `jupyter-notebook` not found.
```
and `sys.argv[0]` is pointing to the raw python interpreter instead of the wrapper.

Another solution would be patching the sysconfig of new python environments, but I'm not sure if it's really needed.
