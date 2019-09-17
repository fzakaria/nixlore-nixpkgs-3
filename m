From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.splitString throws "stack overflow (possible infinite recursion)" on big strings
Date: Tue, 17 Sep 2019 15:24:05 +0000
Message-ID: <68951.c532271287@nixpkgs.nixlore.dev>
In-Reply-To: <68951@nixpkgs.nixlore.dev>
References: <68951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68951#issuecomment-532271287
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably fails because your input string is too big. `builtins.split` should perform better in this case.
