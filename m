From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Mon, 07 Dec 2015 22:05:27 +0000
Message-ID: <11467.c162680740@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-162680740
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running in VirtualBox 5.0.10

The duplicate mesa-noglu is nothing new:

```
~> nix-store -qR /run/opengl-driver | grep mesa
/nix/store/8sxa34shq6zkdh8i6869mn3ksrx7qbbc-mesa-noglu-10.6.9
/nix/store/jcigz9kr14vnqyjwsj8q3rfr4ac9ijbg-mesa-noglu-10.6.9
/nix/store/kv1b19hx18g8kwqb62v15hnrnnqw3369-mesa-noglu-10.6.9-drivers
/nix/store/rz15qah68x7iw26vpl2ncl735j5s08kl-mesa-drivers+txc-10.6.9
~> nix-store -qR /run/opengl-driver | grep llvm
/nix/store/qyi57rvy210bkrkj7wfg4hqw9gs8aivr-llvm-3.6.2
```

Updated to master and X starts just fine:

```
~> nix-store -qR /run/opengl-driver | grep mesa
/nix/store/6j2j155gwn00n8dh22dpb20xzwzfddws-mesa-noglu-11.0.5
/nix/store/z9araisk7yp5h1gr8m353v3v77vsa440-mesa-noglu-11.0.5
/nix/store/dk2s1yzbixfjhp7qqb9rkqv2mhs92zbg-mesa-noglu-11.0.5-drivers
/nix/store/nc1xkbdllm6ldmgqv7szzc5srgkzdzz4-mesa-drivers+txc-11.0.5
 ~> nix-store -qR /run/opengl-driver | grep llvm
/nix/store/1g96l7b6x9jahkpshj9lbz51xc7dw7vh-llvm-3.7.0
```

Config: https://gist.github.com/NeQuissimus/dcfb0a062dfb17671e4d

Could it be in gdm?
