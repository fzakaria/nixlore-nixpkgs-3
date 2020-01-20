From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPXE cannot be built with `PRIVKEY` make flag
Date: Mon, 20 Jan 2020 07:44:28 +0000
Message-ID: <78079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78079
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Attempting to build the current ipxe with PRIVKEY makeflag (mentioned here: https://ipxe.org/crypto):

```
{ ipxe }:

let
  clientCert = ./cert.crt;
  clientKey = ./cert.key;
  rootCert = ./root.crt;
in
  ipxe.overrideAttrs (attrs: rec {
    name = "my-ipxe";
    enabledOptions = attrs.enabledOptions ++ [
      "CERT_CMD"
      "DIGEST_CMD"
    ];
    makeFlags = attrs.makeFlags ++ [
      "CERT=${clientCert}"
      "PRIVKEY=${clientKey}"
      "TRUST=${rootCert}"
      "EMBED=${./init.ipxe}"
    ];
  })
```

Results in a problem during build stating something about missing build target.

```
make[1]: *** No rule to make target 'bin-x86_64-efi/.private_key.der', needed by 'bin-x86_64-efi/privkey.o'.  Stop.
```

Full logs: [ipxe.txt](https://github.com/NixOS/nixpkgs/files/4084975/ipxe.txt)

**To Reproduce**

Try the above derivation. And try building it.

My certs/keys are ECDSA format. That may be affecting this as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78079
