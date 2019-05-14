From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide regulatory.db info via /lib/firmware when supported
Date: Tue, 14 May 2019 18:13:23 +0000
Message-ID: <57053.c492349106@nixpkgs.nixlore.dev>
In-Reply-To: <57053@nixpkgs.nixlore.dev>
References: <57053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57053#issuecomment-492349106
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get the `regulatory.db` file loaded, you need to add `wireless-regdb` to `hardware.firmware`.

```
hardware.firmware = with pkgs; [ wireless-regdb ];
````

`ls -l $(nix path-info nixpkgs.wireless-regdb)/lib/firmware` to see the files.


Then you should see the following in `dmesg`:

```
[    2.532137] cfg80211: Loading compiled-in X.509 certificates for regulatory database
```

I haven't quite figured out what the best way to set the correct regulatory domain is however... short of just using `iw`.
