From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Wed, 28 Nov 2018 13:49:33 +0000
Message-ID: <50900.c442452858@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-442452858
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but is it that much different from using
>
> ```
> pythonPackages.drmaa.override {
>   libdrmaa = runCommand "libdrmaa.so" {}
>                        "install -m444 /opt/sge/lib/lx-amd64/libdrmaa.so $out";
> }
> ```

That's as you mentioned not pure either. You don't know what exactly lives in `/opt/...`, so you're relying on an external dependency.

> There is not much we can do to really prevent an impure setup.

The more I think about this, the more I agree with this.

As expressed previously I (personally) don't think that such a package should live in `nixpkgs` then and is far better suited for an overlay which contains derivations that are mainly suited for development purposes (and partly impure builds/build products).

I absolutely understand though if you disagree with me here, in that case let's ask an experienced maintainer, ok? :)
