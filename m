From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Sun, 17 Apr 2016 03:40:26 +0000
Message-ID: <14697.c210947935@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-210947935
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some way this could work for nix when installed as a prefix on
another distro? Could the search path be somewhere in /nix/var instead of
/run? If a nix installed program such as perl or python is running in
another distro thats set up with sss in the nsswitch conf file, then nix's
glibc should still be able to find the nix-installed libnss_sss.so file.
On Apr 16, 2016 8:34 PM, "Tuomas Tynkkynen" notifications@github.com
wrote:

> The ld.so.conf thing is probably not going to be well received. Instead
> what could work is to patch glibc to search for the NSS modules in say,
> /run/nss-modules and then have a NixOS module to populate that if SSSD is
> enabled. This is similar to how OpenGL drivers are handled on NixOS.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-210947636
