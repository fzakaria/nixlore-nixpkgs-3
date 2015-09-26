From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ihaskell fails at startup
Date: Sat, 26 Sep 2015 12:45:42 +0000
Message-ID: <10074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10074
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my log:
```
Sep 26 14:38:54 katara bash[23809]: ihaskell:
Sep 26 14:38:54 katara bash[23809]: Ran commands:
Sep 26 14:38:54 katara bash[23809]: which jupyter
Sep 26 14:38:54 katara bash[23809]: which ipython
Sep 26 14:38:54 katara bash[23809]: /nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/bin/ipython --version
Sep 26 14:38:54 katara bash[23809]: which /nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/bin/ipython
Sep 26 14:38:54 katara bash[23809]: withTmpDir
Sep 26 14:38:54 katara bash[23809]: rm -f /tmp/tmpThreadId41804289383846930886
Sep 26 14:38:54 katara bash[23809]: mkdir /tmp/tmpThreadId41804289383846930886
Sep 26 14:38:54 katara bash[23809]: mkdir -p /tmp/tmpThreadId41804289383846930886/haskell
Sep 26 14:38:54 katara bash[23809]: writefile /tmp/tmpThreadId41804289383846930886/haskell/kernel.json
Sep 26 14:38:54 katara bash[23809]: cp /nix/store/sjay5j8f3iiblkwlszknzr3y7iidh69r-ihaskell-0.8.0.0/share/x86_64-linux-ghc-7.10.2/ihaskell-0.8.0.0/html/kernel.js /tmp/tmpThreadId41804289383846930886/haskell/kernel.js
Sep 26 14:38:54 katara bash[23809]: cp /nix/store/sjay5j8f3iiblkwlszknzr3y7iidh69r-ihaskell-0.8.0.0/share/x86_64-linux-ghc-7.10.2/ihaskell-0.8.0.0/html/logo-64x64.png /tmp/tmpThreadId41804289383846930886/haskell/logo-64x64.png
Sep 26 14:38:54 katara bash[23809]: which ipython
Sep 26 14:38:54 katara bash[23809]: /nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/bin/ipython kernelspec install --user /tmp/tmpThreadId41804289383846930886/haskell --replace
Sep 26 14:38:54 katara bash[23809]: which /nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/bin/ipython
Sep 26 14:38:54 katara bash[23809]: rm -rf /tmp/tmpThreadId41804289383846930886
Sep 26 14:38:54 katara bash[23809]: Exception: error running: /nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/bin/ipython kernelspec install --user /tmp/tmpThreadId41804289383846930886/haskell --replace
Sep 26 14:38:54 katara bash[23809]: exit status: 1
Sep 26 14:38:54 katara bash[23809]: stderr: Traceback (most recent call last):
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/bin/.ipython-wrapped", line 10, in <module>
Sep 26 14:38:54 katara bash[23809]: load_entry_point('ipython==4.0.0', 'console_scripts', 'ipython')()
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/lib/python2.7/site-packages/IPython/__init__.py", line 118, in start_ipython
Sep 26 14:38:54 katara bash[23809]: return launch_new_instance(argv=argv, **kwargs)
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/fbd4wcwhyl8iq6p853zj75yq4av3bhmq-python2.7-traitlets-4.0.0/lib/python2.7/site-packages/traitlets/config/application.py", line 591, in launch_instance
Sep 26 14:38:54 katara bash[23809]: app.initialize(argv)
Sep 26 14:38:54 katara bash[23809]: File "<string>", line 2, in initialize
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/fbd4wcwhyl8iq6p853zj75yq4av3bhmq-python2.7-traitlets-4.0.0/lib/python2.7/site-packages/traitlets/config/application.py", line 75, in catch_config_error
Sep 26 14:38:54 katara bash[23809]: return method(app, *args, **kwargs)
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/lib/python2.7/site-packages/IPython/terminal/ipapp.py", line 305, in initialize
Sep 26 14:38:54 katara bash[23809]: super(TerminalIPythonApp, self).initialize(argv)
Sep 26 14:38:54 katara bash[23809]: File "<string>", line 2, in initialize
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/fbd4wcwhyl8iq6p853zj75yq4av3bhmq-python2.7-traitlets-4.0.0/lib/python2.7/site-packages/traitlets/config/application.py", line 75, in catch_config_error
Sep 26 14:38:54 katara bash[23809]: return method(app, *args, **kwargs)
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/lib/python2.7/site-packages/IPython/core/application.py", line 386, in initialize
Sep 26 14:38:54 katara bash[23809]: self.parse_command_line(argv)
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/z49mh0ivxwlwnn4hqhd21xizpg1la7nv-python2.7-ipython-4.0.0/lib/python2.7/site-packages/IPython/terminal/ipapp.py", line 300, in parse_command_line
Sep 26 14:38:54 katara bash[23809]: return super(TerminalIPythonApp, self).parse_command_line(argv)
Sep 26 14:38:54 katara bash[23809]: File "<string>", line 2, in parse_command_line
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/fbd4wcwhyl8iq6p853zj75yq4av3bhmq-python2.7-traitlets-4.0.0/lib/python2.7/site-packages/traitlets/config/application.py", line 75, in catch_config_error
Sep 26 14:38:54 katara bash[23809]: return method(app, *args, **kwargs)
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/fbd4wcwhyl8iq6p853zj75yq4av3bhmq-python2.7-traitlets-4.0.0/lib/python2.7/site-packages/traitlets/config/application.py", line 487, in parse_command_line
Sep 26 14:38:54 katara bash[23809]: return self.initialize_subcommand(subc, subargv)
Sep 26 14:38:54 katara bash[23809]: File "<string>", line 2, in initialize_subcommand
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/fbd4wcwhyl8iq6p853zj75yq4av3bhmq-python2.7-traitlets-4.0.0/lib/python2.7/site-packages/traitlets/config/application.py", line 75, in catch_config_error
Sep 26 14:38:54 katara bash[23809]: return method(app, *args, **kwargs)
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/fbd4wcwhyl8iq6p853zj75yq4av3bhmq-python2.7-traitlets-4.0.0/lib/python2.7/site-packages/traitlets/config/application.py", line 418, in initialize_subcommand
Sep 26 14:38:54 katara bash[23809]: subapp = import_item(subapp)
Sep 26 14:38:54 katara bash[23809]: File "/nix/store/q55vjaam9cv78xf10mlj2smwai7psx14-python2.7-ipython_genutils-0.1.0/lib/python2.7/site-packages/ipython_genutils/importstring.py", line 31, in import_item
Sep 26 14:38:54 katara bash[23809]: module = __import__(package, fromlist=[obj])
Sep 26 14:38:54 katara bash[23809]: ImportError: No module named jupyter_client.kernelspecapp
Sep 26 14:38:54 katara systemd[1]: ihaskell.service: main process exited, code=exited, status=1/FAILURE
Sep 26 14:38:54 katara systemd[1]: Unit ihaskell.service entered failed state.
Sep 26 14:38:54 katara systemd[1]: ihaskell.service failed.
```
cc @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10074
