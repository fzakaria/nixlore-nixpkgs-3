From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 13:37:24 +0000
Message-ID: <607250.rc5109581091@nixpkgs.nixlore.dev>
In-Reply-To: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5109581091
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231133724.yGxQVSNejxvpYl464VguIVYlOZUYaSan0wJFPRTM5sE@z>

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    patchelf --add-rpath ${lib.makeLibraryPath dlopenLibs} $out/bin/.misterdownloadmanager-wrapped
> +  '';
> +
> +  # Upstream tests spawn local HTTP/FTP lab servers and exercise the GUI CLI.
> +  doCheck = false;

Any specific reasons for disabling the entire test suite?
- The Linux Nix sandbox supports loopback networking. [source.](https://github.com/NixOS/nix/blob/master/src/libstore/linux/build/linux-derivation-builder.cc#L759-L772)
- Upstream already marks some GUI-dependent tests as ignored. [here's an example!](https://github.com/anefzaoui/misterdownloadmanager/blob/v0.6.1/crates/app/tests/startup_tray.rs#L191)

Could we keep the unit tests enabled and only skip the tests that actually fail under sandboxing?
