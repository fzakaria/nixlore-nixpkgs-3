From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: set-source-date-epoch-to-latest.sh uses non-portable 'stat -c'
Date: Thu, 04 Feb 2016 05:22:10 +0000
Message-ID: <12809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12809
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Observed on OS X 10.11.3)

For at least a couple of ruby packages (not sure the extent), I noticed:

```
unpacking sources
find: cannot search `': No such file or directory
/nix/store/0p1afvl8jcpi6dvsq2n58i90w9c59vz1-set-source-date-epoch-to-latest.sh: line 12: [: : integer expression expected
```

This is coming from `./pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh` which is doing this:

```
    # Get the last modification time of all regular files, sort them,
    # and get the most recent. Maybe we should use
    # https://github.com/0-wiz-0/findnewest here.
    local -a res=($(find "$path" -type f -print0 | xargs -0 -r stat -c '%Y %n' | sort -n | tail -n1))
    local time="${res[0]}"
    local newestFile="${res[1]}"

    # Update $SOURCE_DATE_EPOCH if the most recent file we found is newer.
    if [ "$time" -gt "$SOURCE_DATE_EPOCH" ]; then
```

And the error is because `$time` evaluates to the empty string.

Not sure yet if there is another problem, but at minimum, `stat -c` is not supported on OS X. `stat -f` is, but that means something entirely different on GNU systems.

Example repro: `nix-env -i lolcat`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12809
