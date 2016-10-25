From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c++: added support of libcxx with clang
Date: Tue, 25 Oct 2016 08:56:07 +0000
Message-ID: <19832.c255977241@nixpkgs.nixlore.dev>
In-Reply-To: <19832@nixpkgs.nixlore.dev>
References: <19832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19832#issuecomment-255977241
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No blocker for me. Anyway, there's still the need to choose compiling against stdc++ includes vs libc++ includes. As irods needs the "-nostdinc++" flag, we also need the dependencies to be build with this flag (especially avro-c++ and boost) or resulting libraries are incompatibles, leading to unresolved symbols at linking.
