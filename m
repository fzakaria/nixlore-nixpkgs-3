From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 19:45:08 +0000
Message-ID: <64047.c515789547@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-515789547
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to me that `build.py` does some stuff for calling python itself, for running tests - this may be dropping/mangling PYTHONPATH or whatever the nix infrastructure does. This may need to be worked around to get tests to function.

It might be good to get some wxPython people to review our stuff at some point?

Edit:
Temporary workaround: patch to the following: 
```os.environ['PYTHONPATH'] = os.environ['PYTHONPATH']+ ":" + phoenixDir()```
Will ask upstream to patch.
