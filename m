From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sat, 10 Apr 2021 21:21:52 +0000
Message-ID: <38509.c817203907@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817203907
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused as to how one even would go about solving this, because kernel version is from the perspective of a container, impure state independent of the container's configs. The impure state would have to be inspected no?

So more impure state would have to be introduced into the module system.

You can't just do `boot.kernelPackages.kernel.version = "5.4"; #hack to fix https://github.com/NixOS/nixpkgs/issues/38509 ` because that appears to break something else.
