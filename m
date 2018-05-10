From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is unable to connect to pulseaudio
Date: Thu, 10 May 2018 11:51:47 +0000
Message-ID: <39635.c388031900@nixpkgs.nixlore.dev>
In-Reply-To: <39635@nixpkgs.nixlore.dev>
References: <39635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39635#issuecomment-388031900
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried enabling anonymous clients in your ip range?

I think I had to do

```
    tcp = {
      enable = true;
      anonymousClients.allowedIpRanges = [ "127.0.0.1" ];
    };
```

but I'm not sure where that came from.
