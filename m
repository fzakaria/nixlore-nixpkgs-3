From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Thu, 27 Aug 2015 10:04:31 +0000
Message-ID: <9471.c135369978@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-135369978
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python packages `gmpy` and `gmpy2` fail with pypy. They're both C python extension modules that are incompatible with pypy and thus should be disabled. `gmpy_cffi` is supposed to be compatible but we haven't packaged that.
