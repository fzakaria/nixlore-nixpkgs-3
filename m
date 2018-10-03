From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 03 Oct 2018 10:19:39 +0000
Message-ID: <42838.c426584050@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-426584050
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed all the points in my previous message https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-419328767

From my side the PR is feature complete so now it's up to reviewers to decide what's wrong/false 
To run the tests `$ nix-build -A tests.kernel-config  ~/nixpkgs3`

A kernel I have in my overlay to test
```
    linux_test = let 
      # mininetConfigStructured = {};
      configStructured = with prev.lib.kernel; prev.lib.mkMerge [ 
    BPF = yes;
    BPF_SYSCALL = yes;
    VIRTIO            = mkForce yes;


      ];
    in
    prev.linux_latest.override {
      kernelPreferBuiltin = true;
      structuredExtraConfig = configStructured;
  };
```
