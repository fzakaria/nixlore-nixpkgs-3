From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Tue, 02 Apr 2019 21:43:13 +0000
Message-ID: <57027.rc271507513@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r271507513
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix b/pkgs/desktops/gnome-3/extensions/taskwhisperer/default.nix
> @@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "GNOME Shell TaskWarrior GUI";
>      license = licenses.gpl3Plus;
> +    broken = true; # Likely broken https://github.com/cinatic/taskwhisperer/issues/60

I think the issue is about trying to use the extension version for GNOME 3.32 in GNOME 3.30. v12 claims to support 3.32: https://github.com/cinatic/taskwhisperer/blob/v12/taskwhisperer-extension@infinicode.de/metadata.json
