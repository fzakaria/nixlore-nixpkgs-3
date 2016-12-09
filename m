From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Testing `nixos-rebuild switch`
Date: Fri, 09 Dec 2016 07:37:35 +0000
Message-ID: <20886.c265952327@nixpkgs.nixlore.dev>
In-Reply-To: <20886@nixpkgs.nixlore.dev>
References: <20886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20886#issuecomment-265952327
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related, when i was trying to fix xen, a ``nixos-rebuild switch`` would restart all xen related services, but messed something up

about 2 minutes after that, a watchdog within the hypervisor would trip, and the machine would hard-reset

it made it rather difficult to debug stuff until i had figured that out, and switched to ``nixos-rebuild boot && shutdown -r now``

but automatically testing that with nixos's qemu framework would be even more difficult
