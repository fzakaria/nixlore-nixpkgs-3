From: "AntonyBrand" <AntonyBrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Tue, 03 Jul 2018 17:42:52 +0000
Message-ID: <42924.c402238519@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-402238519
X-GitHub-Login: AntonyBrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More help to reproduce:

https://github.com/AntonyBrand/py-todo/commit/ae6b9c6eaa7c41a73b27cbe3f2479f6fe6d8ae0d

Contains a very basic flask app in ```src/application.py``` 👍 

```
#!/usr/bin/env python

from flask import Flask
app = Flask(__name__)

@app.route('/')
def hello_world():
    return 'Hello, middle bench!!'
```

```./run_map``` should work (```./run_server``` does!) but it fails with the error above:

```
[nix-shell:~/repos/py-todo]$ ./run_map 
 * Serving Flask app "src/application.py" (lazy loading)
 * Environment: development
 * Debug mode: on
 * Running on http://127.0.0.1:5000/ (Press CTRL+C to quit)
 * Restarting with stat
  File "/nix/store/jx467x1rpga9ic0fjp5qygd1ja3rsnli-python3.6-Flask-1.0.2/bin/flask", line 2
    export PATH='/nix/store/89ammdpygm0cx2y4184x4kfvsncc0dsr-python3-3.6.5/bin:/nix/store/jx467x1rpga9ic0fjp5qygd1ja3rsnli-python3.6-Flask-1.0.2/bin:/nix/store/amah49jgii6lbvq3igmncjmll34qm71i-python3.6-setuptools-39.2.0/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
```
