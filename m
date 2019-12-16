From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB controller not detected
Date: Mon, 16 Dec 2019 17:46:17 +0000
Message-ID: <75774.c566167290@nixpkgs.nixlore.dev>
In-Reply-To: <75774@nixpkgs.nixlore.dev>
References: <75774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75774#issuecomment-566167290
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be some issue with the rules priority. The extraRules are 99-local.rules, so maybe try a higher one like:

```
services.udev.packages = [ (pkgs.writeTextFile {
    name = "99-nintendo-controller.rules";
    text = ''
        SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="0337", MODE="0666";
    '';
    destination = "/etc/udev/rules.d/40-nintendo-controller.rules";
  })
];
