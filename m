From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace `command-not-found' with nix-index
Date: Sun, 16 Jan 2022 05:44:43 +0000
Message-ID: <39789.c1013815491@nixpkgs.nixlore.dev>
In-Reply-To: <39789@nixpkgs.nixlore.dev>
References: <39789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39789#issuecomment-1013815491
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-index is much slower than `command-not-found`:
>
> ```
> <hexagon:~>% time command-not-found 'yt-dlp'
> The program 'yt-dlp' is not in your PATH. It is provided by several packages.
> You can make it available in an ephemeral shell by typing one of the following:
>   nix-shell -p python38Packages.yt-dlp
>   nix-shell -p python38Packages.yt-dlp-light
>   nix-shell -p python39Packages.yt-dlp
>   nix-shell -p python39Packages.yt-dlp-light
> command-not-found 'yt-dlp'  0.03s user 0.01s system 97% cpu 0.044 total
> <hexagon:~>% time nix-locate --whole-name 'bin/yt-dlp'
> yt-dlp-light.out                                    651 x /nix/store/ny548a35xyn61n9sinmwnck74bwh7kng-python3.9-yt-dlp-2021.10.22/bin/yt-dlp
> yt-dlp.out                                          714 x /nix/store/r1anad4h6xhffzrpzd2fdmph6qhp687b-python3.9-yt-dlp-2021.10.22/bin/yt-dlp
> python38Packages.yt-dlp-light.out                   652 x /nix/store/7grwipnamfhc6k3cdlc7lp134icf4qzv-python3.8-yt-dlp-2021.10.22/bin/yt-dlp
> python38Packages.yt-dlp.out                         715 x /nix/store/l418f9jv12c427cwna6pr1xjx7dnhiyn-python3.8-yt-dlp-2021.10.22/bin/yt-dlp
> nix-locate --whole-name 'bin/yt-dlp'  1.15s user 0.05s system 99% cpu 1.201 total
> ```
>
> This makes sense, since nix-index has to store a lot more information and support partial searches, but it makes nix-index difficult to use as a "command not found" handler. Since `command-not-found` can get away with a much less sophisticated implementation and be much faster, I believe `command-not-found` and nix-index should be separate. (`command-not-found` will probably have to be updated to work with flakes, however.)

Is this not just because the current index is bigger? If nix-index would use a smaller database that just contains `$out/bin` the speed is probably similar.
