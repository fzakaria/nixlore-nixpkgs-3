From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Remove jack2 by default
Date: Mon, 24 Jun 2019 09:52:19 +0000
Message-ID: <63677.c504941833@nixpkgs.nixlore.dev>
In-Reply-To: <63677@nixpkgs.nixlore.dev>
References: <63677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63677#issuecomment-504941833
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@averelld Yes, definitely a typo on my side [here](https://github.com/NixOS/nixpkgs/pull/54398/files#diff-c366b8ce64df5be37708454f340e869eR72), as having it both as optional and non-optional doesn't make sense:

```
  ++ optionals stdenv.isLinux [ libv4l libpulseaudio libavc1394 libiec61883 libgudev jack2 ]
  ++ optionals (stdenv.isLinux && enableJack) [
    jack2
  ];
```

> Alternately, we could always build it, since I have already split ffado in #63393

@jtojnar This PR still looks correct though; if we want to always build jack support, we should simply set `enableJack ? true`, I think.

Do you agree?
