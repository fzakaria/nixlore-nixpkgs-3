From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.splitString throws "stack overflow (possible infinite recursion)" on big strings
Date: Tue, 17 Sep 2019 15:57:36 +0000
Message-ID: <68951.c532285354@nixpkgs.nixlore.dev>
In-Reply-To: <68951@nixpkgs.nixlore.dev>
References: <68951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68951#issuecomment-532285354
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with reimplementing `splitString` using `builtins.split` is that the latter accepts regex'es, so we would need to filter out regex syntax to stay compatible. Another solution would be to just deprecate `splitString`.
