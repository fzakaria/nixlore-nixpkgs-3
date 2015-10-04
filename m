From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 04 Oct 2015 13:05:40 +0000
Message-ID: <10100.c145348912@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-145348912
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this issue locally, unless the asserting mechanism is no longer working, the option is well evaluated:

```
$ NIX_PATH=nixos=$(pwd) NIXOS_CONFIG=$(pwd)/test.nix nixos-option assertions
Value:
[ { assertion = false; message = "Option services.docker.storageDriver is not defined (required because\nservices.docker.enable is true).\n"; } … ]
```

with the following test file:

```
{
  virtualisation.docker.enable = true;
}
```

Did you forgot to set the NIX_PATH to use the modified version?
