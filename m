From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: upgrade to 20.0.0
Date: Tue, 07 Apr 2020 13:14:41 +0000
Message-ID: <83080.c610379290@nixpkgs.nixlore.dev>
In-Reply-To: <83080@nixpkgs.nixlore.dev>
References: <83080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83080#issuecomment-610379290
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `graalvm*-ee` is its license. To me, it makes sense to create 2 new packages, `graalvm8-bin` and `graalvm11-bin`, using the binaries provided by graalvm-ce-builds. We have similar solutions for other packages. For example, for firefox there is also a `-bin` version. 

I agree that ideally graalvm should be built from source, but right now hydra fails to build it:
https://hydra.nixos.org/job/nixpkgs/trunk/graalvm8.x86_64-linux
I'd like to fix it and also add a new build based on openjdk11, but the derivation is pretty complex, there are a lot of patches and I have no idea where to start.

My suggestion is to add a `-bin` version. This way, packages depending on graalvm (like `clj-kondo`) could temporarily use it until someone has the time to fix and update the source version. Even after that, we can keep the `-bin` version, since it should be relatively easy to maintain. 

I want to avoid blocking people depending on packages built with graalvm. As far as I know, right now we have only 2 of those packages, `clj-kondo` and `babashka`, but I guess that soon we'll have more binaries built with graalvm.

Thanks to @volth and @hlolli for their work on `graalvm8`, you put a lot of effort into it. I'd like to know if my suggestion makes sense to you or you see some problems.
