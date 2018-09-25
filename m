From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 25 Sep 2018 19:21:26 +0000
Message-ID: <43833.c424468904@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-424468904
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, https://hydra.nixos.org/build/81725278 includes that but references bootstrap-tools.

```
$ head -n1 /nix/store/7rx33a09xsgx5vbhdwb992v86f1n81ph-xz-5.2.4-bin/bin/xzdiff
#!/nix/store/yvc7kmw98kq547bnqn1afgyxm8mxdwhp-bootstrap-tools/bin/sh
```

I also tested revering this commit on top of staging earlier today and that fixed the references so I'm pretty sure it's this and not one of the other darwin stdenv changes for CoreFoundation. Hopefully staging looks reasonable again after 9c4b11e9a06.
