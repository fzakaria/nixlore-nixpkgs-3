From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Fri, 19 Jun 2020 00:55:07 +0000
Message-ID: <80956.c646377040@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-646377040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for `azure-cli`, the previous version was deprecated  (and eventually didn't even build), so i just replaced it. But, the acutal command changed from azure to az, so I wasn't worried about giving the false hope that previous workflows were still supported.

But for `awscli`, it just depends. Seems like they both use the `aws` command, so I would lean toward creating a new derivation `awscli-v2` (or whatever makes sense). These implementation-specific details can also be discussed in a PR as well
