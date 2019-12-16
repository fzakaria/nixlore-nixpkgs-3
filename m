From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Mon, 16 Dec 2019 20:28:21 +0000
Message-ID: <74893.c566229303@nixpkgs.nixlore.dev>
In-Reply-To: <74893@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#issuecomment-566229303
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair, it will be awkward if we had something like:
```
    python3Packages.pkgsMkl.pkgsCuda
```
then again, this would be opposed to:
```
  (python3Packages.override {
    MklSupport = true;
    CudaSupport = true;
 })
```
