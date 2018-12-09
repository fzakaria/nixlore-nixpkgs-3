From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libselinux: fix cross compilation
Date: Sun, 09 Dec 2018 14:32:16 +0000
Message-ID: <51201.c445542741@nixpkgs.nixlore.dev>
In-Reply-To: <51201@nixpkgs.nixlore.dev>
References: <51201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51201#issuecomment-445542741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libselinux needs native python to compute the installation prefix.
Swig generates the c code for the extension and needs python.h at compile,
so we put python into buildInputs.
The generated shared library is correct.
