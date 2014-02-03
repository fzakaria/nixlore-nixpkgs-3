From: "MoritzMaxeiner" <MoritzMaxeiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Replace the current Yubikey PBA implementation with the previous one.
Date: Mon, 03 Feb 2014 22:41:53 +0000
Message-ID: <1669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1669
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale:
- The main reason for choosing to implement the PBA in accordance
  with the Yubico documentation was to prevent a MITM-USB-attack
  successfully recovering the new LUKS key.
- However, a MITM-USB-attacker can read user id and password when
  they were entered for PBA, which allows him to recover the new
  challenge after the PBA is complete, with which he can challenge
  the Yubikey, decrypt the new AES blob and recover the LUKS key.
- Additionally, since the Yubikey shared secret is stored in the
  same AES blob, after such an attack not only is the LUKS device
  compromised, the Yubikey is as well, since the shared secret
  has also been recovered by the attacker.
- Furthermore, with this method an attacker could also bruteforce
  the AES blob, if he has access to the unencrypted device, which
  would again compromise the Yubikey, should he be successful.
- Finally, with this method, once the LUKS key has been recovered
  once, the encryption is permanently broken, while with the previous
  system, the LUKS key itself it changed at every successful boot,
  so recovering it once will not necessarily result in a permanent
  breakage and will also not compromise the Yubikey itself (since
  its secret is never stored anywhere but on the Yubikey itself).

Summary:
The current implementation opens up up vulnerability to brute-forcing
the AES blob, while retaining the current MITM-USB attack, additionally
making the consequences of this attack permanent and extending it to
the Yubikey itself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1669
base-commit: 8d877463f697cdd965343fcf3636d64f1efce633
