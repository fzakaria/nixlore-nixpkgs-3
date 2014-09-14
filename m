From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added "deadbeef" package
Date: Sun, 14 Sep 2014 04:36:16 +0000
Message-ID: <4067.c55515268@nixpkgs.nixlore.dev>
In-Reply-To: <4067@nixpkgs.nixlore.dev>
References: <4067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4067#issuecomment-55515268
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There exist some config flags user can set in their own/system config that your package might want to check as well. For example, `libao` does a pulseaudio check like this:

```
  libao = callPackage ../development/libraries/libao {
    usePulseAudio = config.pulseaudio or true;
  };
```
