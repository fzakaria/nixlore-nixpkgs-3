From: "shen390s" <shen390s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: re-run of nixos-rebuild may be failed if the first run of nixos-rebuild failed
Date: Mon, 11 May 2015 09:45:40 +0000
Message-ID: <7806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7806
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. run nixos-rebuild as normal
```
[root@pc13x:~/tmp/nix]# nixos-rebuild switch --upgrade     
downloading Nix expressions from ‘https://nixos.org/releases/nixos/14.12/nixos-14.12.658.ccf672c/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5017k  100 5017k    0     0   378k      0  0:00:13  0:00:13 --:--:--  487k
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/22inggzrbd5gz2pk34ab73sl5qzf0vcx-system-path.drv
  /nix/store/x30c1qb53fabyvbw2kv373h4j83bvp5y-system-crontab.drv
  /nix/store/i5xab5p6l9f2blsqzrmjq3yhfa4lwgwc-unit-script.drv
```
<the first run has been failed>
1. retry to run nixos-rebuild
```
[root@pc13x:~/tmp/nix]# nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://nixos.org/releases/nixos/14.12/nixos-14.12.658.ccf672c/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
unpacking channels...
/nix/store/7rlvlgy875zs98y3rz06mmnaaa66vbr7-xz-5.0.7/bin/xz: (stdin): File format not recognized
/nix/store/rygv74phd82c106qynz7l0rmg4rvrlzd-gnutar-1.27.1/bin/tar: This does not look like a tar archive
/nix/store/rygv74phd82c106qynz7l0rmg4rvrlzd-gnutar-1.27.1/bin/tar: Exiting with failure status due to previous errors
builder for ‘/nix/store/z7i9x8hkhz4g3zwcgdy01s3ngwgc2f9p-nixos-14.12.658.ccf672c.drv’ failed with exit code 2
error: build of ‘/nix/store/z7i9x8hkhz4g3zwcgdy01s3ngwgc2f9p-nixos-14.12.658.ccf672c.drv’ failed
cannot unpack the channels at /run/current-system/sw/bin/nix-channel line 150.
```
<failed to retrieve the nixexprs.tar.xz>
1. The reason of problem is caused by following:
```
    if (defined $cacheDir) {
        my $urlHash = hashString("sha256", 1, $url);
        writeFile "$cacheDir/$urlHash.url", $url;
        $cachedHashFN = "$cacheDir/$urlHash.$hashType";
        $cachedTimestampFN = "$cacheDir/$urlHash.stamp";
        @cacheFlags = ("--time-cond", $cachedTimestampFN) if -f $cachedHashFN && -f $cachedTimestampFN;
    }

    # Perform the download.
    my @curlFlags = ("curl", $url, "-o", $tmpFile, "--fail", "--location", "--max-redirs", "20", "--disable-epsv", "--cookie-jar", "$tmpDir/cookies", "--remote-time", (split " ", ($ENV{NIX_CURL_FLAGS} || "")));
    (system $Nix::Config::curl @curlFlags, @cacheFlags) == 0 or die "$0: download of ‘$url’ failed\n";

    if (defined $cacheDir && ! -e $tmpFile) {
        # Curl didn't create $tmpFile, so apparently there's no newer
        # file on the server.
        $hash = readFile $cachedHashFN or die;
        $finalPath = makeFixedOutputPath(0, $hashType, $hash, $name);
        unless (isValidPath $finalPath) {
            print STDERR "cached contents of ‘$url’ disappeared, redownloading...\n";
            $finalPath = undef;
            (system $Nix::Config::curl @curlFlags) == 0 or die "$0: download of ‘$url’ failed\n";
        }
    }
```
 when curl run with option "--time-cond" but without new file to be retrieved, the local file will be created but with 0 byte size.

we can verify this by run following:
```
[rshen@pc13x:~/tmp/ex1]$ ls

[rshen@pc13x:~/tmp/ex1]$ curl https://nixos.org/releases/nixos/14.12/nixos-14.12.658.ccf672c/nixexprs.tar.xz -o x.tar.xz --remote-time --time-cond /nix/var/nix/channel-cache/09jbvf525lhchnbfbc1cfwqjwf0s6v6g166jrinlkzak1hmz6r7j.stamp 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0

[rshen@pc13x:~/tmp/ex1]$ ls -l 
total 1
-rw-r--r-- 1 rshen wheel 0 May 11 17:44 x.tar.xz
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7806
