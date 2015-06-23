From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixos virtualbox module, additional options
Date: Tue, 23 Jun 2015 11:17:29 +0000
Message-ID: <8462.c114447544@nixpkgs.nixlore.dev>
In-Reply-To: <8462@nixpkgs.nixlore.dev>
References: <8462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8462#issuecomment-114447544
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to use this to make some parts of /home available in the final image. But I have trouble to get this to work, I suspect the build-user can't see it. I have passed this additional option to QEMU `-virtfs local,path=/home/,security_model=none,mount_tag=home`. Any ideas how I can make this work?

edit: I forgot to mount it... added a new commit that also documents how one can provide additional files to the image.
