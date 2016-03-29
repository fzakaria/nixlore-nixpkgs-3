From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Tue, 29 Mar 2016 07:02:14 +0000
Message-ID: <14237.c202746976@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#issuecomment-202746976
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I do that, app engine fails to launch.
```
Traceback (most recent call last):
  File "/nix/store/3gggs6rswzw6x02jwv664vj1c2mqm8nx-google-app-engine-sdk-1.9.35/lib/python2.7/site-packages/dev_appserver.py", line 83, in <module>
    _run_file(__file__, globals())
  File "/nix/store/3gggs6rswzw6x02jwv664vj1c2mqm8nx-google-app-engine-sdk-1.9.35/lib/python2.7/site-packages/dev_appserver.py", line 79, in _run_file
    execfile(_PATHS.script_file(script_name), globals_)
  File "/nix/store/3gggs6rswzw6x02jwv664vj1c2mqm8nx-google-app-engine-sdk-1.9.35/lib/python2.7/site-packages/google/appengine/tools/devappserver2/devappserver2.py", line 35, in <module>
    from google.appengine.tools.devappserver2 import api_server
  File "/nix/store/3gggs6rswzw6x02jwv664vj1c2mqm8nx-google-app-engine-sdk-1.9.35/lib/python2.7/site-packages/google/appengine/tools/devappserver2/api_server.py", line 51, in <module>
    from google.appengine.api.logservice import logservice_stub
  File "/nix/store/3gggs6rswzw6x02jwv664vj1c2mqm8nx-google-app-engine-sdk-1.9.35/lib/python2.7/site-packages/google/appengine/api/logservice/logservice_stub.py", line 24, in <module>
    import sqlite3
  File "/nix/store/2mh0qqaqpd53yql19fqm1fq4cy73f8ah-python-2.7.11/lib/python2.7/sqlite3/__init__.py", line 24, in <module>
    from dbapi2 import *
  File "/nix/store/2mh0qqaqpd53yql19fqm1fq4cy73f8ah-python-2.7.11/lib/python2.7/sqlite3/dbapi2.py", line 28, in <module>
    from _sqlite3 import *
ImportError: No module named _sqlite3
```
