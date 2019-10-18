From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pstreams library
Date: Fri, 18 Oct 2019 12:58:24 +0000
Message-ID: <71320.rc336477202@nixpkgs.nixlore.dev>
In-Reply-To: <71320.rc336443202@nixpkgs.nixlore.dev>
References: <71320@nixpkgs.nixlore.dev> <71320.rc336443202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71320#discussion_r336477202
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pstreams/default.nix b/pkgs/development/libraries/pstreams/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "POSIX Process Control in C++";
> +    longDescription = ''
> +      PStreams allows you to run another program from your C++ application and
> +      to transfer data between the two programs similar to shell pipelines.
> +
> +      In the simplest case, a PStreams class is like a C++ wrapper for the

We don't really set a maximum length [in the manual](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes). We have other packages with truly long `longDescription` (cf factorio or hedgewars) and it still renders properly on nixos.org package listing.

But here we can probably lose the last paragraph and still retain the essential bits of information.
