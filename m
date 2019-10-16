From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Wed, 16 Oct 2019 19:02:40 +0000
Message-ID: <71211.c542845944@nixpkgs.nixlore.dev>
In-Reply-To: <71211@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#issuecomment-542845944
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a problem with the protobuf installation. In particular because Python 2 doesn't support [implicit namespace packages](https://www.python.org/dev/peps/pep-0420/). Chucking `__init__.py`s into the `google` and `google/protobuf` directories of the installation seems to "fix" the problem, although I doubt that's the proper/clean solution (that's certainly not what pip does). What I don't understand is why the pip-installed version doesn't have the same issue. Also I wonder why this hasn't been a (reported) issue for any other Python packages using protobuf.
