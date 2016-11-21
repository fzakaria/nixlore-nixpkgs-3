From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pugixml: fix darwin build
Date: Mon, 21 Nov 2016 21:32:55 +0000
Message-ID: <20616.c262073912@nixpkgs.nixlore.dev>
In-Reply-To: <20616@nixpkgs.nixlore.dev>
References: <20616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20616#issuecomment-262073912
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I think it's just a CMake problem. Somehow it's not finding a "target_compile_features" for our clang. Here's the error you get without it:

```
CMake Error at CMakeLists.txt:30 (target_compile_features):
  target_compile_features no known features for CXX compiler

  "Clang"

  version 3.7.1.


-- Configuring incomplete, errors occurred!
```
