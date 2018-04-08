From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-image: provide correct MTU
Date: Sun, 08 Apr 2018 08:04:26 +0000
Message-ID: <38605.c379529799@nixpkgs.nixlore.dev>
In-Reply-To: <38605@nixpkgs.nixlore.dev>
References: <38605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38605#issuecomment-379529799
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `usePredictableInterfaceNames` is false it should be `eth0`. Additional is indeed a problem, 
this could be solved with an systemd networkd rule like this:

```
[Match]
Type = ethernet
[LINK] 
MTUBytes =1460
```
