From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.cheroot is broken due to missing dependencies in unstable
Date: Thu, 28 Jun 2018 07:33:47 +0000
Message-ID: <42715.c400940855@nixpkgs.nixlore.dev>
In-Reply-To: <42715@nixpkgs.nixlore.dev>
References: <42715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42715#issuecomment-400940855
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @FRidh 
Adding  ```backports_functools_lru_cache``` to ```checkInputs``` works, but ```testmon``` is not packaged.
I would disable it, to do it we need to remove the ```--testmon``` flag from ```pytest.ini```.
I can remove the flag with ```substituteInPlace``` at the start of the ```checkPhase```, can't do in ```preCheck```.
Is there a better way to do it?
