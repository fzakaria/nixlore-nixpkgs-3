From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow passing extra paths to non-python packages into python.buildEnv.
Date: Sat, 10 Sep 2016 10:20:51 +0000
Message-ID: <18273.c246104106@nixpkgs.nixlore.dev>
In-Reply-To: <18273@nixpkgs.nixlore.dev>
References: <18273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18273#issuecomment-246104106
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of being able to add other paths, so +1 for that. 

However, I am not sure what the right solution is. In this case, Theano needs `gcc`. We've added `stdenv` to `propagatedBuildInputs`, but its not available with `python.buildEnv` because we filter out the non-Python packages. Furthermore, `gcc` is not on the `PATH` of the interpreter either.

Should we actually filter non-Python packages in the first place? The purpose of the `buildEnv` is that the binaries (including interpreter) can find all Python libraries and therefore all it needs to do is to wrap the binaries setting `PYTHONHOME` I don't see any point in the filtering. @bennofs, what do you think?
