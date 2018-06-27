From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flask-restful tests fail broken with aniso8601 >3.0
Date: Wed, 27 Jun 2018 09:38:47 +0000
Message-ID: <42641.c400609277@nixpkgs.nixlore.dev>
In-Reply-To: <42641@nixpkgs.nixlore.dev>
References: <42641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42641#issuecomment-400609277
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the failing check with:
```
preCheck=''
  sed -i "409i @unittest.skip(\"broken with aniso > 3.0.0\")" tests/test_inputs.py
  '';
```
works, but this depends on injecting ```@unittest.skip("broken with aniso > 3.0.0")``` exactly on the line above the test declaration, and will fail in the future if line number changes.

Alternatively, we can remove the entire ```tests/test_inputs.py``` file or update flask-restful to use a version with commit https://github.com/flask-restful/flask-restful/commit/54979f0a49b2217babc53c5b65b5df10b6de8e05, which fixes this bug (no version with this commit is avaliable on pypy).
