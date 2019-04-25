From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledmon: init at 0.92
Date: Thu, 25 Apr 2019 16:32:32 +0000
Message-ID: <60206.rc278633656@nixpkgs.nixlore.dev>
In-Reply-To: <60206.patch.9cfb2c0697d6@nixpkgs.nixlore.dev>
References: <60206@nixpkgs.nixlore.dev> <60206.patch.9cfb2c0697d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60206#discussion_r278633656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ledmon/default.nix b/pkgs/tools/system/ledmon/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "ledmon";
> +    rev = "${ver}";
> +    sha256 = "1lz59606vf2sws5xwijxyffm8kxcf8p9qbdpczsq1b5mm3dk6lvp";
> +  };
> +
> +  buildInputs = [ udev sg3_utils ];
> +
> +  installPhase = ''

It is better not to override `installPhase` (disregarding hooks) but rely on the generic builder:

```nix
installTargets = [ "install" "install-systemd" ];
makeFlags = [
  "MAN_INSTDIR=${placeholder" out"}/share/man"
  "SYSTEMD_SERVICE_INSTDIR=${placeholder" out"}/lib/systemd/system"
  "LEDCTL_INSTDIR=${placeholder" out"}/sbin"
  "LEDMON_INSTDIR=${placeholder" out"}/sbin"
];
```
