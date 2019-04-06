From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Sat, 06 Apr 2019 17:37:09 +0000
Message-ID: <59010.rc272803099@nixpkgs.nixlore.dev>
In-Reply-To: <59010.patch.12fb4154c5bf@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.patch.12fb4154c5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272803099
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/stable.nix b/pkgs/tools/misc/vdirsyncer/stable.nix
> @@ -0,0 +1,52 @@
> [...]
> +    make DETERMINISTIC_TESTS=true test
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/pimutils/vdirsyncer;
> +    description = "Synchronize calendars and contacts";
> +    license = licenses.mit;
> +    maintainers = [ loewenheim ];

```suggestion
    maintainers = with maintainers; [ loewenheim ];
```

The maintainers are in `lib.maintainers`.  This error here causes evaluation to fail, as you can see from the failing @GrahamcOfBorg check below.
