From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.tensorflow: 1.14.0 -> 1.15.0
Date: Mon, 11 Nov 2019 15:24:21 +0000
Message-ID: <71282.c552489059@nixpkgs.nixlore.dev>
In-Reply-To: <71282@nixpkgs.nixlore.dev>
References: <71282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71282#issuecomment-552489059
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor This seems to stem from `protobuf` being an alias for `protobuf3_7`.  ~~Tensorflow-1.15.0 does seem to require `protobuf3_6` though.~~

Relevant upstream commit: https://github.com/tensorflow/tensorflow/commit/f92a0e6a9becfb95429bbcc886d5d7dc494fc704

**Edit**... or maybe not. I have a hard time telling which code is from which project here... Actually, it seems to be that they actually upgraded protobuf to 3.8.0 in v1.15.0, but that commit above is not present in 1.15.0
