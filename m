From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-systemd: init at 0.1.0
Date: Sun, 15 Jul 2018 20:50:42 +0000
Message-ID: <43550.rc202554105@nixpkgs.nixlore.dev>
In-Reply-To: <43550.patch.4b8bb6a65aee@nixpkgs.nixlore.dev>
References: <43550@nixpkgs.nixlore.dev> <43550.patch.4b8bb6a65aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43550#discussion_r202554105
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rofi-systemd/default.nix b/pkgs/tools/system/rofi-systemd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    systemd
> +  ];
> +
> +  fixupPhase = ''
> +    patchShebangs $out/bin
> +
> +    wrapProgram $out/bin/rofi-systemd --prefix PATH : "${wrapperPath}"
> +  '';

Using

```nix
{
  postFixup = ''
    wrapProgram $out/bin/rofi-systemd --prefix PATH : "${wrapperPath}"
  '';
}
```

instead of overriding the `fixupPhase` would be more elegant here.
