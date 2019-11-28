From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iwd: 0.22 -> 1.0
Date: Thu, 28 Nov 2019 11:21:45 +0000
Message-ID: <72321.c559454433@nixpkgs.nixlore.dev>
In-Reply-To: <72321@nixpkgs.nixlore.dev>
References: <72321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72321#issuecomment-559454433
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct.
I tried reverting the IWD upgrade. This doesn't work, there were some build failures, I don't remember the details. Presumably some other packages are now depending on the latest IWD.
I tried cherry-picking the NetworkManager upgrade. This builds fine but doesn't solve the problem. Now I get this new error instead:
```
Nov 27 15:00:05 no1 NetworkManager[1026]: <warn>  [1574863205.7424] device (wlp5s0): No agents were available for this request.
Nov 27 15:00:05 no1 NetworkManager[1026]: <error> [1574863205.7425] device (wlp5s0): Activation: (wifi) Network.Connect failed: GDBus.Error:net.connman.iwd.Aborted: Operation aborted
Nov 27 15:00:05 no1 NetworkManager[1026]: <warn>  [1574863205.7433] device (wlp5s0): Activation: failed for connection 'Leazero'
```
