From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Wed, 13 Nov 2019 21:01:34 +0000
Message-ID: <73061.c553600481@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-553600481
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Can you open another PR adding above change
```
 systemd.services.samba-smbd = {
    after = [ "samba-nmbd.service" ];
  };
```

to the samba module?
