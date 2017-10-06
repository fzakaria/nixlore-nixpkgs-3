From: "zzamboni" <zzamboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: fix Ruby and libffi libraries on Darwin
Date: Fri, 06 Oct 2017 06:52:21 +0000
Message-ID: <30094.c334673627@nixpkgs.nixlore.dev>
In-Reply-To: <30094@nixpkgs.nixlore.dev>
References: <30094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30094#issuecomment-334673627
X-GitHub-Login: zzamboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej on the contrary. With the previous version, the replaced versions of Ruby and the gems are causing warnings on Darwin. With my patch, the Vagrant-bundled copies of Ruby and the gems are left alone on Darwin (this section is triggered by `(! stdenv.isDarwin)`), and only the other binaries and libraries are replaced with the system ones.
