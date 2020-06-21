From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Sun, 21 Jun 2020 09:20:15 +0000
Message-ID: <49866.c647102648@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-647102648
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 It was a while since I did the deep dive into the whole mess that is cephs handling of python modules with Cpython, but if I remember correctly, due to how they initialized the actual interprenter, the PYTHONPATH env variable did not propagate to the actual interprenter that it then starts all modules with. This is a "working as intended" of the Cpython API, iirc it even said in the documentation around the functions they used that if you wanted to preserve env vars, like PYTHONPATH, you had to explicitly set them ahead of invoking the Cpython interprenter.
And that is ofc not done by cephs code, but its interesting that you could get `$(toPythonPath $out)/ceph-1.0.0-py3.7.egg` to work with it.
