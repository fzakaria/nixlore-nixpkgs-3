From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask patch reversion causing breakage in development mode
Date: Mon, 28 Dec 2020 22:14:41 +0000
Message-ID: <72345.c751880576@nixpkgs.nixlore.dev>
In-Reply-To: <72345@nixpkgs.nixlore.dev>
References: <72345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72345#issuecomment-751880576
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround for flask users that requires code modification, this `application.run(debug=True)` works because it avoids the self-exec:

https://stackoverflow.com/questions/17309889/how-to-debug-a-flask-app/17309954#17309954

```python
from flask import Flask

application = Flask(__name__)

@application.route("/")
def hello():
  return "Hello World!"

if __name__ == '__main__':
  application.run(debug=True)
```

when that file is run with `python thatfile.py` in `nix-shell -p 'python3.withPackages (ps: with ps; [ flask ])'`.
