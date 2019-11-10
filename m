From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Sun, 10 Nov 2019 11:53:20 +0000
Message-ID: <71578.c552187712@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-552187712
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure that there is something wrong with the opengl-driver runpath (for libcuda): [1c429ac#diff-02b80aedf2ac4a1f97ca849034b2e240](https://github.com/NixOS/nixpkgs/commit/1c429acbffc650d960ec64014e9af92c8f2577f3#diff-02b80aedf2ac4a1f97ca849034b2e240)
> Couldn't really find it in any of the outputs of `readelf -d`

Ok, sorry about the noise, `libtensorflow-bin` does actually contain `/run/opengl-driver/lib` in the runpath if correctly built with `cudaSupport`, however the nvidia_x11 dependency is probably not supposed to be there.
