From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consider a torrent for build inputs
Date: Sat, 18 Feb 2023 14:21:04 +0000
Message-ID: <16953.c1435687543@nixpkgs.nixlore.dev>
In-Reply-To: <16953@nixpkgs.nixlore.dev>
References: <16953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16953#issuecomment-1435687543
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved to PR
```nix
{
  src = fetchBitTorrent {
    btih = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx";
    sha256 = "";
  };
```
pkgs/build-support/fetchbittorrent/default.nix
```nix
{ stdenvNoCC
, fetchFromGitHub
, aria2
, cacert
}:

{
  btih,
  sha256 ? null,
  hash ? null,
  name ? null,
  # TODO implement "flat" mode = produce a single file in $out
  outputHashMode ? "recursive", # "recursive" or "flat"
  outputHashAlgo ? "sha256",
  dontUpload ? false,
  # TODO implement partial download, similar to git sparse checkout
  # https://github.com/NixOS/nixpkgs/pull/135881
  #files ? null,
} @ attrs: stdenvNoCC.mkDerivation {
  name = attrs.name or "btih-${btih}";
  trackerlist = (fetchFromGitHub {
    # https://github.com/ngosang/trackerslist
    # using trackers by IP address to avoid DNS blocking
    owner = "ngosang";
    repo = "trackerslist";
    rev = "8ba874e69da0532166644922ea207da3084dff66"; # 2023-02-18
    sha256 = "sha256-QCE7gDtDBLLpFgGWa3r/1YOz16dTXKx6rYy8m0DCH8k=";
  }) + "/trackers_best_ip.txt"; # 16 trackers
  #}) + "/trackers_all_ip.txt"; # 97 trackers
  nativeBuildInputs = [
    # FIXME aria2c has no manpage in nixpkgs
    # https://aria2.github.io/manual/en/html/aria2c.html
    aria2
  ];
  inherit btih outputHashMode outputHashAlgo;
  outputHash = attrs.sha256 or attrs.hash or (throw "sha256 or hash is required");
  buildCommand = ''
    export HOME=$TMP
    mkdir $HOME/.aria2

    # create empty dht.dat file to hide warning
    # TODO file path?
    mkdir -p $HOME/.cache/aria2
    touch $HOME/.cache/aria2/dht.dat
    # /build/.cache/aria2/dht.dat
    # $XDG_CACHE_HOME/aria2/dht.dat
    # $XDG_CACHE_HOME/aria2/dht6.dat

    cat >$HOME/.aria2/aria2.conf <<EOF
    bt-tracker=$(cat $trackerlist | xargs printf "%s,")
    seed-time=0
    ca-certificate=${cacert}/etc/ssl/certs/ca-bundle.crt
    # TODO? use impure env for dht-listen-port
    listen-port=6881
    dht-listen-port=6881
    enable-dht=true
    check-integrity=true
    file-allocation=prealloc
    download-result=hide
    summary-interval=10
    ${if !dontUpload then "" else ''
      # TODO disable seeding completely
      # this will limit upload to 1 byte/sec
      max-upload-limit=1
    ''}
    EOF

    mkdir $out
    cd $out
    echo fetching bittorrent $btih ...
    aria2c "magnet:?xt=urn:btih:$btih"
  '';
}
```
