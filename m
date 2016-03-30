From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS user sockets: install section missing
Date: Wed, 30 Mar 2016 08:54:57 +0000
Message-ID: <14195.c203329721@nixpkgs.nixlore.dev>
In-Reply-To: <14195@nixpkgs.nixlore.dev>
References: <14195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14195#issuecomment-203329721
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such targets are enabled but, the map to targets function is not enabled for user units but this seems to not have any difference (see this https://github.com/joelmo/nixpkgs/commit/d93930db901cdb549adc348f5a3d09ccbe785f6a). I get the same problem sometimes the unit will enter a failed state. And all these targets are available without the patch:

```
  basic.target                                         loaded active active  Basic System
  default.target                                       loaded active active  Default
  paths.target                                         loaded active active  Paths
  sockets.target                                       loaded active active  Sockets
  timers.target                                        loaded active active  Timers

```

Also using `sockets.target` made no difference. basic includes sockets timers and paths targets.
