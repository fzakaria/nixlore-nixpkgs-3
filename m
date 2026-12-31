From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt{5,6}.qtbase: fix certificate check for IPv6 addresses
Date: Thu, 31 Dec 2026 17:41:05 +0000
Message-ID: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231174105.GtW2xFFNz3gISADX5MFuWzbUQ4y5o4w3MNJ97q24ZLg@z>

When connecting to an IPv6 address, QSslSocket accepted a certificate from a trusted CA whose common name is not a valid host name, for example "Some Company" or another IPv6 address.

The patch was supplied with the report by Mohammed al-Ramadany and is not upstream yet. This was submitted to linux-distros and to a few others distros.

End of embargo was: 31 December 2026, 16:00 UTC

For reference OpenBSD applied the same fix:
https://cvsweb.openbsd.org/ports/x11/qt6/qtbase/patches/patch-src_network_ssl_qsslsocket_cpp?rev=1.3
https://cvsweb.openbsd.org/ports/x11/qt5/qtbase/patches/patch-src_network_ssl_qsslsocket_cpp?rev=1.6

I confirmed everything was working as expected with some throwaway client and certificates:
```cpp
// Usage: client <ca.pem> <host> <port>
//
// Exit code: 0 = accepted, 1 = refused, 2 = wrong usage, 3 = unreadable CA file

#include <QCoreApplication>
#include <QFile>
#include <QSslCertificate>
#include <QSslConfiguration>
#include <QSslSocket>

#include <cstdio>

constexpr int TimeoutMs = 5000;

int main(int argc, char **argv)
{
    QCoreApplication app(argc, argv);

    if (argc != 4) {
        std::fprintf(stderr, "Usage: %s <ca.pem> <host> <port>\n", argv[0]);
        return 2;
    }

    const QString caPath = argv[1];
    const QString host = argv[2];
    const quint16 port = QString(argv[3]).toUShort();

    QFile caFile(caPath);
    if (!caFile.open(QIODevice::ReadOnly)) {
        std::fprintf(stderr, "Cannot read %s\n", qPrintable(caPath));
        return 3;
    }

    // Trust only the test CA.
    QSslConfiguration config = QSslConfiguration::defaultConfiguration();
    config.setCaCertificates(QSslCertificate::fromDevice(&caFile));

    QSslSocket socket;
    socket.setSslConfiguration(config);
    socket.connectToHostEncrypted(host, port);
    const bool accepted = socket.waitForEncrypted(TimeoutMs);

    std::printf("Qt %s ssl=%d %s %s\n",
                qVersion(),
                QSslSocket::supportsSsl(),
                accepted ? "ACCEPTED" : "REFUSED",
                accepted ? "" : qPrintable(socket.errorString()));

    return accepted ? 0 : 1;
}
```
Certificates used to connect to ::1 with a CN `Some Company` and no SAN or a SAN and a CN like `2001:db8::99`  are now properly refused.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609911
base-commit: 709fba61b70eb99b8e0bc27e7440d149cac9df8d
