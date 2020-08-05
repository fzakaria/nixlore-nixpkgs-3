From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Wed, 05 Aug 2020 22:10:53 +0000
Message-ID: <29661.c669547181@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-669547181
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I check the cmake configuration of the llvm sources git repository, there's this line:

`CMAKE_CXX_COMPILER               /nix/store/291ldi6fqsbmkbvbs8is4mcg3jb64ld4-gcc-wrapper-8.3.0/bin/g++`

Thus, I cannot see clearly how reverting commit "0fc66280..." would have effect on the building of this custom llvm version.
(Notice that it does not come from: https://github.com/llvm  - It comes from: http://root.cern.ch/git/llvm.git)

However I like your idea of changing compiler. Going to try that.
