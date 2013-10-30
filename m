From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go does not play nice with x509
Date: Wed, 30 Oct 2013 18:04:52 +0000
Message-ID: <1152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1152
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x509 creates env var OPENSSL_X509_CERT_FILE and puts ca-bundle.crt in /etc/ssl/certs/ca-bundle.crt

However, go's crypto srcs for unix are at http://golang.org/src/pkg/crypto/x509/root_unix.go and importantly have:

```
12  var certFiles = []string{
13      "/etc/ssl/certs/ca-certificates.crt",     // Linux etc
14      "/etc/pki/tls/certs/ca-bundle.crt",       // Fedora/RHEL
15      "/etc/ssl/ca-bundle.pem",                 // OpenSUSE
16      "/etc/ssl/cert.pem",                      // OpenBSD
17      "/usr/local/share/certs/ca-root-nss.crt", // FreeBSD
18  }
```

so (a) it doesn't look at the OPENSSL_... env var at runtime, which would probably be the ideal solution; (b) none of the paths match where x509 puts its bundle.

Also, I wonder if go should actually depend on x509 too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1152
