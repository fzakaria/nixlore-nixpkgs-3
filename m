From: "raymondhoagland" <raymondhoagland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BundlerEnv UTF-8 encoding
Date: Thu, 14 Sep 2017 17:42:35 +0000
Message-ID: <29385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29385
X-GitHub-Login: raymondhoagland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to install certain gems through bundlerEnv (namely xcode-install) the nix-shell crashes while building packages, specifically when trying to execute gen-bin-stubs.rb for the gem.

Trying to track down the issue, it looks like the problem is that one of the executables uses the 🎉 symbol which isn't ASCII-safe and the script ultimately breaks [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb#L21).

Modifying the gen-bin-stubs script and printing out the `LC_ALL` and `LANG` ENV values leads me to believe bundlerEnv is wiping the environment out as they both end up nil.  Checking the default external_encoding in the script thereby shows Ruby is using `US-ASCII`, which causes the encoding snafu.

Is there any way to properly inject these variables into the bundlerEnv to account for this?  Manually changing the script to read the file as UTF-8  gets around the problem but I'm pretty sure that's not a good fix-all.  Workaround looks like
```
executables = File.read("#{path}/nix-support/gem-meta/executables", :encoding => 'utf-8').split
```
Another alternative (again not a great solution) is to set the default external encoding at the beginning of gen-bin-stubs through
```ruby
Encoding.default_external="UTF-8"
```
The actual environment settings (outside of nix) uses
```bash
LC_ALL=en_US.UTF-8
LANG=en_US.UTF-8
```
Relevant piece of the default.nix script
```nix
with import <nixpkgs>{};

let
    gems = bundlerEnv {
        name = "test";
        inherit ruby_2_3;
        gemdir = ./.;
        # gemfile = ./Gemfile;
        # lockFile = ./Gemfile.lock;
        # gemset = ./gemset.nix;
    };
in

stdenv.mkDerivation rec {
    name = "test";
    version = "0.1.0";
    preInstall = ''
    unset GEM_PATH
    '';
    buildInputs = [
        # Ruby
        ruby_2_3
        bundler bundix
        libxslt libxml2 pkgconfig libffi libiconv
        gems

        wget
    ];
}
```
### Steps to reproduce
Create a gemfile with xcode-install, generate the Gemfile.lock, and define the gemset.nix using bundix.
Running nix-shell should display the error. (e.g.)
```bash
/nix/store/wz11skksfy6ps3kprd4g2w8x4c50xas4-gen-bin-stubs.rb:21:in `split': invalid byte sequence in US-ASCII (ArgumentError)
       	from /nix/store/wz11skksfy6ps3kprd4g2w8x4c50xas4-gen-bin-stubs.rb:21:in `block in <main>'
       	from /nix/store/wz11skksfy6ps3kprd4g2w8x4c50xas4-gen-bin-stubs.rb:17:in `each'
       	from /nix/store/wz11skksfy6ps3kprd4g2w8x4c50xas4-gen-bin-stubs.rb:17:in `<main>'
builder for ‘/nix/store/fsnrwx4wkngg8jxgyshyfdfhdj5368z1-test.drv’ failed with exit code 1
error: build of ‘/nix/store/fsnrwx4wkngg8jxgyshyfdfhdj5368z1-test.drv’ failed
```
## Technical details
System: Darwin
Nix version: 1.11.7
Nixpkgs version: 17.09pre102933.26625c9
Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29385
