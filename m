From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way to set owner of config file
Date: Fri, 10 Mar 2017 01:03:53 +0000
Message-ID: <11604.c285541185@nixpkgs.nixlore.dev>
In-Reply-To: <11604@nixpkgs.nixlore.dev>
References: <11604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11604#issuecomment-285541185
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I change the chown with environment.etc?

Aha, found it with https://nixos.org/nixos/options.html#etc.

Example:

```
    environment.etc.myfile = {
      target = "mydir/myfile1";
      text = "blabla";
      mode = "0440";
      uid = config.ids.uids.postgres;
    };
```
