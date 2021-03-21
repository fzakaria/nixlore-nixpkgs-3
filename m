From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mutt-ics: Init at 2020-02-26
Date: Sun, 21 Mar 2021 02:44:09 +0000
Message-ID: <81111.rc598210721@nixpkgs.nixlore.dev>
In-Reply-To: <81111.patch.49427b5ebeee@nixpkgs.nixlore.dev>
References: <81111@nixpkgs.nixlore.dev> <81111.patch.49427b5ebeee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81111#discussion_r598210721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt-ics/default.nix b/pkgs/applications/networking/mailreaders/mutt-ics/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = with python3Packages; [
> +    icalendar
> +    dateutil
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
