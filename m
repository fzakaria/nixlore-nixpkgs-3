From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Sun, 10 Nov 2024 22:23:20 +0000
Message-ID: <32556.c2466960037@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-2466960037
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmickelin 

I added:

```nix
kernelParams = [
  "plymouth.use-simpledrm"
];
```

But it still shows boot messages between the first splash and the login manager. I think this issue needs to be fixed on a more fundamental level, as mentioned by @michaelpj:

> Yeah, currently we install Plymouth into the stage 2 of the initrd. So you don't get it until then, and if if stage 2 is very fast, you won't see much of it at all! I don't know why it goes into stage 2, @abbradar set it up initially, so might know.

@peterhoeg Did you ever got around to cleaning up that patch?
