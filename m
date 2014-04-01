From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add options for enabling libvirtd TLS and certificates in nixos
Date: Tue, 01 Apr 2014 10:35:37 +0000
Message-ID: <2092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2092
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Libvirtd remote connections

libvirtd requires that you setup TLS server (and potentially client) certificates and keys to enable remote connections.

To allow this to be configured in nixos this patch makes the following options available: 
- **virtualisation.libvirtd.listen** Starts libvirtd with the listen_tls option. (Default: false)
- **virtualisation.libvirtd.authorityCert** Sets the trusted CA certificate in pem format. (Default: "")
- **virtualisation.libvirtd.serverCert** Sets the server´s certificate signed by the CA. (Default: "")
- **virtualisation.libvirtd.serverKey** Sets the server´s private key. (Default: "")
- **virtualisation.libvirtd.clientCert** Sets the default client certificate signed by the CA in pem format. (Default: "")
- **virtualisation.libvirtd.clientKey** Sets the default client key. (Default: "")
## Systemd tweak.

I was also seeing issues where libvirtd would not shutdown or restart correctly when running with `listen` enabled. By removing the "--daemon" option and letting systemd manage the process without forking seemed to resolve this.

**I believe removing the `--daemon` option has made the "post-start" script redundant (as systemd correctly waits anyway). Was there any reason why libvirtd was set to fork? What was the purpose of the post-start script?**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2092
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
