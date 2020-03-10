From: "thmzlt" <thmzlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Tue, 10 Mar 2020 03:33:54 +0000
Message-ID: <79699.c596884597@nixpkgs.nixlore.dev>
In-Reply-To: <79699@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#issuecomment-596884597
X-GitHub-Login: thmzlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed changes to set Python as a check phase input. Should be good to go.

Regarding the issues related to LLVM/GCC versions, they are:

- https://github.com/Morgan-Stanley/hobbes/issues/315: LLVM is used as a JIT compiler and there are breaking changes in its API between releases
- https://github.com/Morgan-Stanley/hobbes/issues/316: Warnings (that fail the build) are triggered by GCC 8

Both issues are expected to be fixed.
