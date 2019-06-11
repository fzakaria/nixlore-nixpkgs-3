From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restoring OpenCL support in Mesa
Date: Tue, 11 Jun 2019 08:52:11 +0000
Message-ID: <62933.c500750035@nixpkgs.nixlore.dev>
In-Reply-To: <62933@nixpkgs.nixlore.dev>
References: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933#issuecomment-500750035
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a potential problem with merging separate outputs: I grepped around a little and noticed that  `xorgserver` depends on `mesa`:

```
➜  nixpkgs git:(stable) ✗ ldd result/lib/xorg/modules/libglamoregl.so
	libgbm.so.1 => /nix/store/10n2qp973b7vb6fd09mwmvcx47axawxn-mesa-noglu-18.3.4/lib/libgbm.so.1 (0x00007fe47cb56000)
```

@athas wouldn't replacing path in `.icd` file do? It should specify path to `libMesaOpenCL.so`.
