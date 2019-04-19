From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siji font is installed but not available
Date: Fri, 19 Apr 2019 00:46:39 +0000
Message-ID: <59847.c484733702@nixpkgs.nixlore.dev>
In-Reply-To: <59847@nixpkgs.nixlore.dev>
References: <59847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59847#issuecomment-484733702
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gzipping doesn't help either. Seems that there are some problems with `pcf` fonts.
Maybe this is contributing to the issue https://lists.freedesktop.org/archives/fontconfig/2005-April/001324.html but I don't know how to check for that.

Users of other distributions also have problems using the font and their problem is solved by using the `bdf` font file instead: https://github.com/stark/siji/issues/28

I added the `bdf` file and now it works for me:

```
fc-list siji
/nix/store/gq7hnv21hqg8yhzmj3b2xynh5mjx8zwj-siji-2016-05-13/share/fonts/bdf/siji.bdf: Siji:style=Regular
```

See: #59859
