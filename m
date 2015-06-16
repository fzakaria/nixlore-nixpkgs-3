From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added drive package
Date: Tue, 16 Jun 2015 18:57:33 +0000
Message-ID: <8350.c112528623@nixpkgs.nixlore.dev>
In-Reply-To: <8350@nixpkgs.nixlore.dev>
References: <8350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8350#issuecomment-112528623
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm stuck on `grpc`, which is failing for me and also on Hydra: https://hydra.nixos.org/build/22490000/nixlog/1/tail-reload

It seems grpc needs to depend on gcloud-golang, but gcloud-golang already depends on grpc.
I tried to include the source of gcloud-golang, like oauth2 does:

```
    extraSrcs = [
      { inherit (gcloud-golang) src goPackagePath; }
    ];
```

But that causes other problems.

Is there a way to depend on only a subPackage of gcloud-golang? Or should this be solved another way?
