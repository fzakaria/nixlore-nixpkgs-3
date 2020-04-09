From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 09 Apr 2020 21:46:35 +0000
Message-ID: <84522.c611768406@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-611768406
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.  I'm not in favour of removing sysctls and boot parameters that have been "upstreamed". The reason for not relying on them to be set by the kernel config to begin with was to better support using e.g., vanilla kernels with the profile, and to generally avoid making too many assumptions about the chosen `linuxPackage`.  I'm personally hesistant to rely on third-party patchsets of this nature, they tend to become unmaintained without notice.
