From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipvsadm missing
Date: Wed, 24 Jan 2018 16:00:49 +0000
Message-ID: <34226.c360181792@nixpkgs.nixlore.dev>
In-Reply-To: <34226@nixpkgs.nixlore.dev>
References: <34226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34226#issuecomment-360181792
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poked at this, looks like it needs `libnl1` which [was removed in 2012](https://github.com/NixOS/nixpkgs/commit/5553546c212152a9cea72e1398b088cda78c7b8b) because it was old and krufty even back then (note the patches required).

That seems like a bit of a show-stopper, unfortunately.
