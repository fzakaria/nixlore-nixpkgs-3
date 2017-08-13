From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCE bootstrap image still weighs in at 100 GB
Date: Sun, 13 Aug 2017 19:02:14 +0000
Message-ID: <28243.c322060553@nixpkgs.nixlore.dev>
In-Reply-To: <28243@nixpkgs.nixlore.dev>
References: <28243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28243#issuecomment-322060553
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the closure size is a problem:

```
$ gsutil cat gs://nixos-cloud-images/nixos-image-17.03.1082.4aab5c5798-x86_64-linux.raw.tar.gz | zcat | wc -c
2786826240
```

But the PR only being in `master` probably is. In that case, it seems to have gone over a lot of people's heads: https://github.com/NixOS/nixops/issues/590

Furthermore, would that mean that this PR would have to be applied to the stable branches to have any observable effect?
