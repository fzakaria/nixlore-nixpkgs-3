From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] pythonPackages.ntlm-auth: 1.0.3 -> 1.4.0 to fix build
Date: Sun, 29 Mar 2020 00:15:54 +0000
Message-ID: <83564.c605537185@nixpkgs.nixlore.dev>
In-Reply-To: <83564@nixpkgs.nixlore.dev>
References: <83564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83564#issuecomment-605537185
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it was useful; I backported the `winkerberos` fix in https://github.com/NixOS/nixpkgs/pull/83631, and now this builds:

```
12 package updated:
python2.7-IBMQuantumExperience python2.7-ntlm-auth (1.0.3 → 1.4.0) python2.7-pywinrm python2.7-requests_ntlm python2.7-resampy python3.7-IBMQuantumExperience python3.7-ntlm-auth (1.0.3 → 1.4.0) python3.7-pywinrm python3.7-requests_ntlm python3.8-IBMQuantumExperience python3.8-ntlm-auth (1.0.3 → 1.4.0) python3.8-requests_ntlm

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bhipple/.cache/nixpkgs-review/pr-83564/build.nix
https://github.com/NixOS/nixpkgs/pull/83564
1 package marked as broken and skipped:
python27Packages.resampy

11 package built:
python27Packages.IBMQuantumExperience python27Packages.ntlm-auth python27Packages.pywinrm python27Packages.requests_ntlm python37Packages.IBMQuantumExperience python37Packages.ntlm-auth python37Packages.pywinrm python37Packages.requests_ntlm python38Packages.IBMQuantumExperience python38Packages.ntlm-auth python38Packages.requests_ntlm
```
