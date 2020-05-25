From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Mon, 25 May 2020 18:15:38 +0000
Message-ID: <88213.c633674426@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-633674426
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual sounds like it's only implicitly available on Linux:

> On Linux, stdenv also includes the patchelf utility. 

Maybe this dependency needs to be added when the target platform is Linux as well? I tried to get patchelf to work, but when I manually put it in the build inputs, I got error messages about files not being ELF executables. I think it tried to patch native Mach-O binaries as well. So the script probably needs to check if the targeted files are ELFs before trying to patch their rpath.
