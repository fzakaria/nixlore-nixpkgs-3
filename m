From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Buildbot is broken
Date: Mon, 20 Jul 2015 19:55:02 +0000
Message-ID: <8909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8909
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or rather, when I try to run `buildbot create-master` on a recent unstable (or even 14.12, I think), it complains as follows:
``` bash
$ buildbot create-master
updating existing installation
creating /home/copumpkin/master.cfg.sample
populating public_html/
populating templates/
Traceback (most recent call last):
  File "/nix/store/4hag5dbmb9gq83r2cp6b9zhfn7gz9ls1-python2.7-Twisted-11.1.0/lib/python2.7/site-packages/twisted/internet/defer.py", line 1181, in unwindGenerator
    return _inlineCallbacks(None, gen, Deferred())
  File "/nix/store/4hag5dbmb9gq83r2cp6b9zhfn7gz9ls1-python2.7-Twisted-11.1.0/lib/python2.7/site-packages/twisted/internet/defer.py", line 1039, in _inlineCallbacks
    result = g.send(result)
  File "/nix/store/r4ydwphvpfqgxmgmjqj4w84akr4p7qjs-buildbot-0.8.10/lib/python2.7/site-packages/buildbot/scripts/create_master.py", line 152, in createMaster
    yield createDB(config)
  File "/nix/store/4hag5dbmb9gq83r2cp6b9zhfn7gz9ls1-python2.7-Twisted-11.1.0/lib/python2.7/site-packages/twisted/internet/defer.py", line 1181, in unwindGenerator
    return _inlineCallbacks(None, gen, Deferred())
--- <exception caught here> ---
  File "/nix/store/4hag5dbmb9gq83r2cp6b9zhfn7gz9ls1-python2.7-Twisted-11.1.0/lib/python2.7/site-packages/twisted/internet/defer.py", line 1039, in _inlineCallbacks
    result = g.send(result)
  File "/nix/store/r4ydwphvpfqgxmgmjqj4w84akr4p7qjs-buildbot-0.8.10/lib/python2.7/site-packages/buildbot/scripts/create_master.py", line 138, in createDB
    yield db.setup(check_version=False, verbose=not config['quiet'])
  File "/nix/store/r4ydwphvpfqgxmgmjqj4w84akr4p7qjs-buildbot-0.8.10/lib/python2.7/site-packages/buildbot/db/connector.py", line 101, in setup
    basedir=self.basedir)
  File "/nix/store/r4ydwphvpfqgxmgmjqj4w84akr4p7qjs-buildbot-0.8.10/lib/python2.7/site-packages/buildbot/db/enginestrategy.py", line 249, in create_engine
    return sa.create_engine(*args, **kwargs)
  File "/nix/store/8dvlxfbbyx9vxxhn5ff1rpcahmqbgcib-python2.7-SQLAlchemy-0.7.10/lib/python2.7/site-packages/sqlalchemy/engine/__init__.py", line 338, in create_engine
    return strategy.create(*args, **kwargs)
  File "/nix/store/r4ydwphvpfqgxmgmjqj4w84akr4p7qjs-buildbot-0.8.10/lib/python2.7/site-packages/buildbot/db/enginestrategy.py", line 203, in create
    self.check_sqlalchemy_version()
  File "/nix/store/r4ydwphvpfqgxmgmjqj4w84akr4p7qjs-buildbot-0.8.10/lib/python2.7/site-packages/buildbot/db/enginestrategy.py", line 198, in check_sqlalchemy_version
    "SQLAlchemy-Migrate version %d.%d.%d" % (version, mvt[0], mvt[1], mvt[2]))
exceptions.RuntimeError: SQLAlchemy version 0.7.11 is not supported by SQLAlchemy-Migrate version 0.6.1
```
So the package builds fine, but fails at runtime due to a b0rked version. I think the issue actually lies in `sqlalchemy_migrate`.

Given that this thing manifests itself as a runtime error, perhaps some sort of extra test is warranted going forward?

cc:
- @bjornfor for maintaining buildbot
- @domenkozar for general knowledge about python ecosystem
- @mlieberman85 for having a vested interest in the outcome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8909
