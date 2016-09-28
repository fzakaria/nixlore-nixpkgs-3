From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avahi issues with 16.09
Date: Wed, 28 Sep 2016 19:02:47 +0000
Message-ID: <19034.c250266667@nixpkgs.nixlore.dev>
In-Reply-To: <19034@nixpkgs.nixlore.dev>
References: <19034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19034#issuecomment-250266667
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(on mobile) My problem was that the NixOS module changed some default values, which caused my availability to stop _publishing_ address/hostname. This is my current config (works on Nixos 16.09):

```
avahi = {
  enable = true;
  nssmdns = true;
  publish.enable = true;
  publish.addresses = true;
  publish.workstation = true;
};
```

Don't know anything about the dbus warning / issue.
