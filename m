From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Mon, 12 Dec 2016 17:18:53 +0000
Message-ID: <21093.c266492048@nixpkgs.nixlore.dev>
In-Reply-To: <21093@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#issuecomment-266492048
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use the vendored libraries, you should remove Qt 5 from the `buildInputs` and either use `patchelf` to set the `RPATH` or make a wrapper to set `LD_LIBRARY_PATH`.
