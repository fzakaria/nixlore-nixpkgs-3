From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium: Custom certificates
Date: Mon, 31 Jul 2017 13:41:54 +0000
Message-ID: <27800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27800
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have a way to provide `chromium` with custom certificates?

I have this in my `configuration.nix`:

```
security = {
    pki.certificates = [
      (lib.fileContents ./registry.crt)
    ];
}
```

However, it turns out that Chromium seems to use NSS and hence does not read the default SSL keystore.
Our Chromium module does not seem the capabilities to inject certificates. Is there another way?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27800
