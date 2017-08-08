From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Tue, 08 Aug 2017 09:32:49 +0000
Message-ID: <24944.rc131864395@nixpkgs.nixlore.dev>
In-Reply-To: <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r131864395
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -1,3 +1,12 @@
> +# Assert that FILE exists and is executable
> +#
> +# assertExecutable FILE
> +assertExecutable() {

What happens if the given path is a symlink to an executable?
