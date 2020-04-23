From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tigervnc: unbreak the build (and add tests)
Date: Thu, 23 Apr 2020 03:45:59 +0000
Message-ID: <85124.rc413486951@nixpkgs.nixlore.dev>
In-Reply-To: <85124.rc407659275@nixpkgs.nixlore.dev>
References: <85124@nixpkgs.nixlore.dev> <85124.rc407659275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85124#discussion_r413486951
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tigervnc.nix b/nixos/tests/tigervnc.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +      server.succeed("vncserver -kill :1")
> +    '';
> +  }) { inherit system; });
> +
> +in with pkgs; {
> +  testTigerVNC = makeVNCTest "tigervnc" tigervnc;
> +  testTightVNC = makeVNCTest "tightvnc" tightvnc;

Yes, the idea was to have one test file for both packages, as they are very similar in their functionality.

What's the best way to proceed? If I'm honest then I'm not completely sure why we use `passthru.tests.tigervnc = nixosTests.tigervnc` which I believe to cause the infinite recursion. I loosely based the test on the test for Mumble, and the Mumble package also does not contain an analogue of this declaration.

Thank you for tending to this pull request! :-)
