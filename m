From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Multi-Layered Docker Images
Date: Thu, 27 Sep 2018 07:50:55 +0000
Message-ID: <47411.c424993584@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411#issuecomment-424993584
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand exactly how your "automatic closure inclusion" differs from `dockerTools.buildImage` and the example doesn't really clear it up.

Using `buildImage` and starting a container from this image outputs "Hello, world!" as expected:

```
pkgs.dockerTools.buildImage {
  name = "hello";
  config.Cmd = [ "${pkgs.hello}/bin/hello" ];
}
```

Also adding it to contents just creates the moral "buildEnv" in /
