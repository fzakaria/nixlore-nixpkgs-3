From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Tue, 08 Aug 2017 15:24:32 +0000
Message-ID: <24944.rc131945632@nixpkgs.nixlore.dev>
In-Reply-To: <24944.rc131864395@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.rc131864395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r131945632
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -1,3 +1,12 @@
> +# Assert that FILE exists and is executable
> +#
> +# assertExecutable FILE
> +assertExecutable() {

It is handled properly.  Cases I just tested:

  * non-executable file: Assertion failure
  * symlink to non-executable file: Assertion failure
  * executable file: Success
  * symlink to executable file: Success
  * traversable directory: Assertion failure
  * symlink to traversable directory: Assertion failure
