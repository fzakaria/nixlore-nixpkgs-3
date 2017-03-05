From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 05 Mar 2017 10:20:57 +0000
Message-ID: <23445.c284218541@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#issuecomment-284218541
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So these are the requirements:
```
libpebble2==0.0.26
enum34==1.0.4
httplib2==0.9.1
oauth2client==1.4.12
progressbar2==2.7.3
pyasn1==0.1.8
pyasn1-modules==0.0.6
pypng==0.0.17
pyqrcode==1.1
requests==2.7.0
rsa==3.1.4
pyserial==2.7
six==1.9.0
virtualenv==13.1.0
websocket-client==0.32.0
wheel==0.24.0
colorama==0.3.3
packaging==16.7
https://s3-us-west-2.amazonaws.com/pebble-sdk-homebrew/pypkjs-1.0.6.tar.gz
```
Apparently they have been fixed by something like `pip freeze`. For many of these dependencies there is absolutely no need to pin them. 

Please try and use the packages we have currently in `python-packages.nix`. Aside from 1 or 2 all of them are already packaged. I highly doubt the sdk won't work without exactly these versions.
