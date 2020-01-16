From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 16 Jan 2020 07:15:01 +0000
Message-ID: <70910.c575016865@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-575016865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, a compromise might be to bump tensorflow -> 2.1.0; but, also keep around a derivation for tensorflow that isn't automatically exposed to python packages, and if we make python packages a proper package scope, you could do something like this with an overlay (much like pkgsMusl):
```
python3.pkgs.tensorflow # tensorflow==2.10
python3.pkgs.withTensorflow_1.tensorflow # tensorflow==1.15.0
```

Then if you reference all your python packages from the same package set, then it will be internally consistent. Of course this comes with the cost of significantly increased complexity
