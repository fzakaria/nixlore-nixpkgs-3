From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client asks to connect accounts after each reboot
Date: Sat, 27 Apr 2019 14:26:29 +0000
Message-ID: <60012.c487290409@nixpkgs.nixlore.dev>
In-Reply-To: <60012@nixpkgs.nixlore.dev>
References: <60012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60012#issuecomment-487290409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add

```nix
  services.nextcloud = {
    enable = true;
    nginx.enable = true;
    hostName = "nextcloud";
    config = {
      adminuser = "admin";
      adminpass = "password";
    };
  };
```

I run `strace` on nextcloud and can confirm that it does not try to load `libsecret.so`, only `libgnome-keyring.so`. Which is weird, as we seem to compile `qtkeychain` with `libsecret` support.

I am not very familiar with Qt ecosystem but at a glance, nothing looks like it is choosing which backends to use in:

https://github.com/nextcloud/desktop/blob/68983c54bbdb522df5c12dea321e57508d1b49ab/src/libsync/creds/httpcredentials.cpp
