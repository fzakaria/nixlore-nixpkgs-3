From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Thu, 24 Jan 2019 02:55:31 +0000
Message-ID: <36948.c457047955@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-457047955
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `dejagnu` is broken on `x86_64-linux` and `i686-linux` with these changes. As I understand it the library may be dynamically loaded by glibc at runtime which makes hunting down failures more difficult (in this case it seems it's some code in `tcl` that triggers loading the library which is no longer available on the search path).
