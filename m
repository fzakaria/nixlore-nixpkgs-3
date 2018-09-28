From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: use isScript to safely check for shebang start
Date: Fri, 28 Sep 2018 07:08:17 +0000
Message-ID: <47446.rc221159023@nixpkgs.nixlore.dev>
In-Reply-To: <47446.patch.f7db28796024@nixpkgs.nixlore.dev>
References: <47446@nixpkgs.nixlore.dev> <47446.patch.f7db28796024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47446#discussion_r221159023
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -19,9 +19,8 @@ patchShebangs() {
>      local newInterpreterLine
>  
>      find "$dir" -type f -perm -0100 | while read f; do

This surprisingly worked well for us. However I wonder if this should be also just use https://stackoverflow.com/a/1120952
