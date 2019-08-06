From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proot-termux: init at 20190505 (termux fork of proot)
Date: Tue, 06 Aug 2019 08:12:20 +0000
Message-ID: <65831.c518560881@nixpkgs.nixlore.dev>
In-Reply-To: <65831@nixpkgs.nixlore.dev>
References: <65831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65831#issuecomment-518560881
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me proot master doesn't work well: There is an error during the installation of nix when moving files stating a file doesn't exist. Since the issue with renameat2 is fixed in master (i related it because it has to do with file moving) i investigated it a bit and according to the logs if i run proot with verbosity 5 and use 'mv -v', it might have to do with localization files, but it could also just be additional errors when mv tries to localize an error message. So all i can say for sure now is that there is an unknown error i haven't been able to track down, and compiling proot statically with debugging symbols seems to recompile a whole lot of libs.

The termux fork of proot just works so far.
