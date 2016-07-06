From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Wed, 06 Jul 2016 14:09:25 +0000
Message-ID: <16754.c230782683@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-230782683
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All my containers are declarative. I use

```
     privateNetwork = true;
     hostAddress = ...
     localAddress = ...
```

Here is sample of session:

```
danbst@iron ~$
$ nixos-container list
d-live
d-test
dashboard
pvk-live
ttt

danbst@iron ~$
$ sudo nixos-container run d-test -- ping d-live
ping: unknown host d-live
```
