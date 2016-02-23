From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Last change in openSSH disables every public key type except DSA
Date: Tue, 23 Feb 2016 15:49:29 +0000
Message-ID: <13393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13393
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into a problem which is the result of a [bug](https://anongit.mindrot.org/openssh.git/commit/?id=ed08510d38) in openSSH (which will be fixed in 7.2), commit a7b7ac8bfb948f05c8956f8de23d806fb7686438 and the fact that `openssh.service.extraConfig` is prepended to `sshd_config`. So `PubkeyAcceptedKeyTypes +ssh-dss` effectively disables every public key type except DSA and I can't login via ssh anymore.
I think we should really deal with this `Match` problem either as proposed in #12265 or #1610.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13393
