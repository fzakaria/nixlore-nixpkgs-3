From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bcache: install udev rules outside initrd too
Date: Sat, 03 Jun 2017 10:46:17 +0000
Message-ID: <26344.c305967267@nixpkgs.nixlore.dev>
In-Reply-To: <26344@nixpkgs.nixlore.dev>
References: <26344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26344#issuecomment-305967267
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. Maybe @dfoxfranke can answer, because it seems that was tested:

```
@dfoxfranke wrote:
Adding bcache-tools to services.udev.packages doesn't quite suffice as a workaround
because of a hardcoded reference to /bin/sh. Instead I had to copy the contents of
69-bcache.rules into services.udev.extraRules and replace /bin/sh with ${pkgs.stdenv.shell}.```
