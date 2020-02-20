From: "Axel-Naumann" <Axel-Naumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 20 Feb 2020 10:32:28 +0000
Message-ID: <64319.c588924398@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-588924398
X-GitHub-Login: Axel-Naumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of comments:
- passing `-DLLVM_BUILD_TOOLS=Off` to cmake should fix the build error.
- The include path search shouldn't be whacky. Cling asks the compiler that was used to build cling for its include path, at runtime, to deal with relocated compilers etc, and find a stdlib that's compatible with the compiler used to build cling.

If you end up having patches that can be upstreamed then please do propose them at https://github.com/root-project/cling . Thanks!
