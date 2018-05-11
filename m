From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: remove bashism from patch
Date: Fri, 11 May 2018 10:54:56 +0000
Message-ID: <40311.c388331271@nixpkgs.nixlore.dev>
In-Reply-To: <40311@nixpkgs.nixlore.dev>
References: <40311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40311#issuecomment-388331271
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't understand why the wrappers created in `/run/wrappers/bin/` are suffixed `*.orig`.

Because it seems that enlightenment looks for the executables at an absolute path starting at `${enlightenment.enlightenment}/lib`. Therefore it does not use the wrapper in `/run/wrappers/bin/` directly. So the original executable is renamed (by adding a `.orig` suffix) and wrapped. The original name (without the `.orig`) extension is then a symbolic link to the wrapper. This way enlightenment is able to run the wrapper (via the symbolic link) using an absolute path that it knows a priory.
