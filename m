From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Wed, 13 Feb 2019 21:01:04 +0000
Message-ID: <55723.c463368637@nixpkgs.nixlore.dev>
In-Reply-To: <55723@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#issuecomment-463368637
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to patch shebangs, it currently fails with the following error locally:

```
./result/bin/x11docker-gui: /nix/store/xlai4ls0n42jml470pkrxp7cmr56rj4i-x11docker-5.4.1/bin/.x11docker-gui-wrapped: /bin/bash: bad interpreter: No such file or directory
./result/bin/x11docker-gui: line 3: /nix/store/xlai4ls0n42jml470pkrxp7cmr56rj4i-x11docker-5.4.1/bin/.x11docker-gui-wrapped: Success
```
