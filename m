From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [wip] Various GNOME 3.26 libraries: update
Date: Sat, 04 Nov 2017 15:33:28 +0000
Message-ID: <30371.c341906109@nixpkgs.nixlore.dev>
In-Reply-To: <30371@nixpkgs.nixlore.dev>
References: <30371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30371#issuecomment-341906109
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next up seems to be that `libinput` needs the equivalent of the old `udev-absolute-path.patch` implemented in meson:
````
Checking that all programs called by relative paths in udev rules exist in /nix/store/zcrp3321v2kfk8p4hlmlwr3h91baj9wy-systemd-234/lib/udev... FAIL
libinput-model-quirks is called in udev rules but not installed by udev
builder for ‘/nix/store/k3l4f1apjdpyn9ccira61nmminfrg4dm-udev-rules.drv’ failed with exit code 1
````

i.e. previously it did:
````
result/lib/udev/rules.d/90-libinput-model-quirks.rules:  IMPORT{program}="/nix/store/qlswcixrd45fqzilgjyb3vh4qxkmij26-libinput-1.7.3/lib/udev/libinput-model-quirks %S%p"
````

but now:
````
result/lib/udev/rules.d/90-libinput-model-quirks.rules:  IMPORT{program}="libinput-model-quirks %S%p"
````
