From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Sun, 23 Jun 2019 16:46:37 +0000
Message-ID: <63692.c504768403@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#issuecomment-504768403
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!

If I remove argparse, entrypoint2 won't build anymore:
```
removing build/bdist.linux-x86_64/wheel
installing
/build/entrypoint2-0.0.6/dist /build/entrypoint2-0.0.6
Processing ./entrypoint2-0.0.0-py3-none-any.whl
Requirement already satisfied: decorator in /nix/store/80wi4jym5nkg5p6djf6s23m2m5hkzji0-python3.7-decorator-4.3.2/lib/python3.7/site-packages (from entrypoint2==0.0.0) (4.3.2)
Collecting argparse (from entrypoint2==0.0.0)
  ERROR: Could not find a version that satisfies the requirement argparse (from entrypoint2==0.0.0) (from versions: none)
ERROR: No matching distribution found for argparse (from entrypoint2==0.0.0)
builder for '/nix/store/189azqcsqp0sdlckc372imdrdxifw7i6-python3.7-entrypoint2-0.0.6.drv' failed with exit code 1
error: build of '/nix/store/189azqcsqp0sdlckc372imdrdxifw7i6-python3.7-entrypoint2-0.0.6.drv' failed
```

And sorry for the confusion: I wanted to add pylint-django and django-jenkins, therefore I had to add some other (currently missing) dependencies.
