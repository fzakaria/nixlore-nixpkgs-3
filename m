From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Mutable users vs authorizedKeysFiles
Date: Sun, 24 Jun 2018 13:18:56 +0000
Message-ID: <42526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42526
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No mutable SSH keys by default for immutable users
    
There are security concerns: someone could upload a new SSH key,
and we will never know. This still can be extended or overridden.
    
The %h placeholder is added to fit both sshd_config and pam_ssh_agent_auth.
Also synchronize keys with openssh.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42526
base-commit: 104194f641abcf3087a1c8800ec261d361e8b8ca
