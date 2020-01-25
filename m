From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] range-v3: Fix the AArch64 build by disabling the tests
Date: Sat, 25 Jan 2020 00:21:03 +0000
Message-ID: <78447.c578352200@nixpkgs.nixlore.dev>
In-Reply-To: <78447@nixpkgs.nixlore.dev>
References: <78447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78447#issuecomment-578352200
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like doCheck does nothing, try `cmakeFlags = optional stdenv.isAarch64 "-DRANGE_V3_TESTS=OFF";`
https://github.com/ericniebler/range-v3/blob/master/CMakeLists.txt#L57
