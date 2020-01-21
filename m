From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sta: init at 2016-01-25
Date: Tue, 21 Jan 2020 11:04:09 +0000
Message-ID: <78141.c576631840@nixpkgs.nixlore.dev>
In-Reply-To: <78141@nixpkgs.nixlore.dev>
References: <78141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78141#issuecomment-576631840
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin.
```
build flags: SHELL=/nix/store/lah3ca47lhzpqfj33wwn48sp3x7g4l43-bash-4.4-p23/bin/bash
clang++ -DPACKAGE_NAME=\"Sta\" -DPACKAGE_TARNAME=\"sta\" -DPACKAGE_VERSION=\"0.1\" -DPACKAGE_STRING=\"Sta\ 0.1\" -DPACKAGE_BUGREPORT=\"simon.c.carter@gmail.com\" -DPACKAGE_URL=\"https://github.com/simonccarter/sta\" -I.     -g -O2 -c -o src/main.o src/main.cpp
src/main.cpp:90:49: error: cannot take the address of an rvalue of type 'std::__1::basic_ostringstream<char, std::__1::char_traits<char>, std::__1::allocator<char> >'
                        string String = static_cast<ostringstream*>( &(ostringstream() << ii->first) )->str();```
