From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Labels for dockerTools
Date: Thu, 30 Nov 2017 19:13:11 +0000
Message-ID: <20852.c348290375@nixpkgs.nixlore.dev>
In-Reply-To: <20852@nixpkgs.nixlore.dev>
References: <20852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20852#issuecomment-348290375
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fubarbaz @NeQuissimus Docker image labels are supported in ``config`` argument of ``buildImage``:

```
    config = {
         Labels = {
             "com.acme.label" = "value";
         }
    }
```

our problem is probably that while our docs say

> config is used to specify the configuration of the  containers that will be started off the built image in Docker. The available options are listed in the Docker Image Specification v1.2.0

[Docker Image Specification](https://github.com/moby/moby/tree/master/image/spec) does not seem to be updated to include labels.
