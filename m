From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Sun, 08 Mar 2020 17:33:44 +0000
Message-ID: <75312.rc389389681@nixpkgs.nixlore.dev>
In-Reply-To: <75312.rc383026315@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.rc383026315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r389389681
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  buildInputs = [ ncurses ];
> +  patches = [
> +    ./patches/adjust-bash-completion-script.patch
> +    ./patches/fix-spelling-errors.patch
> +    ./patches/multipart-ascii.patch
> +  ];
> +  src = fetchurl {
> +    url = "http://marmaro.de/prog/mmh/files/mmh-${version}.tar.gz";

I see, after looking at their website, perhaps:

```
  src = fetchgit {
    url = "http://git.marmaro.de/mmh";
    rev = "mmh-${version}";
    sha256 = "0000000000000000000000000000000000000000000000000000";
  };
```

IMO `fetchgit` is a better choice if it's available. Not from the sense of security, but from the sense of maintainability.

That's just a personal preference of mine :) Feel free to mark this as resolved if you think it's not that important.
