From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace `command-not-found' with nix-index
Date: Sun, 13 Feb 2022 08:42:49 +0000
Message-ID: <39789.c1037931569@nixpkgs.nixlore.dev>
In-Reply-To: <39789@nixpkgs.nixlore.dev>
References: <39789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39789#issuecomment-1037931569
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to implement prefix filtering in `nix-index` to test.

Here is the `nix-index` database with only files matching `/bin/*` added:
```shell
@nix-index <hexagon:~/prog/repos/nix-index>% du -sh data/files
2.8M	data/files
```
The `nix-index` database is only 2.8MiB, compared to the 5.1MiB needed for `command-not-found`'s database.
```shell
@nix-index <hexagon:~/prog/repos/nix-index>% time nix-locate --at-root -w '/bin/yt-dlp' --db data/
yt-dlp.out                                          713 x /nix/store/57sxxkq50rpkrww2s8j7y316avg90f1h-python3.9-yt-dlp-2022.2.4/bin/yt-dlp
yt-dlp-light.out                                    648 x /nix/store/c0zg1q1dv17shdmchkzhvpj1mq6dfwl7-python3.9-yt-dlp-2022.2.4/bin/yt-dlp
python310Packages.yt-dlp.out                        717 x /nix/store/9snrnr6wxpyzylzmqbq6dm9lg6gpyg8d-python3.10-yt-dlp-2022.2.4/bin/yt-dlp
python310Packages.yt-dlp-light.out                  652 x /nix/store/appg4gd91hq32425p4ran8ajs27dxa0p-python3.10-yt-dlp-2022.2.4/bin/yt-dlp
nix-locate --at-root -w '/bin/yt-dlp' --db data/  0.03s user 0.01s system 97% cpu 0.039 total
```
It works at about the same speed.

Overall, I would say using `nix-index` is definitely a good idea.

Here is what needs to happen on the `nix-index` side of things:
- [ ] Get `nix-index` to use flakes to generate the database. This shouldn't be too difficult, as all `nix-index` needs is a path to nixpkgs. It's already possible to make `nix-index` work by using `nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];` in a flake system configuration.
- [ ] Allow changing of the `nix-index` cache server (right now it is hardcoded to `cache.nixos.org`). This is also an easy change.
