From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: core packages: long interpreter lines with long nix store path prefix
Date: Sat, 07 Nov 2015 06:48:31 +0000
Message-ID: <10854.c154640242@nixpkgs.nixlore.dev>
In-Reply-To: <10854@nixpkgs.nixlore.dev>
References: <10854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10854#issuecomment-154640242
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this has to do with long ELF interpreter paths.

Notice that both of the "bad interpreter paths" are cut off at 76 characters: `/opt/2dot7TiB_k8vaketas/ts2/mittevarundatav/_home/m_local/bin_p/Nix/paketiho` and `/opt/2dot7TiB_k8vaketas/ts2/mittevarundatav/_home/m_local/bin_p/Nix/nix_hoid`

Has anyone seen issues with long ELF interpreter paths before? Paging a couple of recent [PatchELF](https://github.com/NixOS/patchelf) contributors: @edolstra, @darealshinji.

Meanwhile, a question and a couple of things you might be able to try:
- Question: have you been able to install anything at all?
- If you want to save some headache, you might be able to [use PRoot](https://nixos.org/wiki/How_to_install_nix_in_home_%28on_another_distribution%29#PRoot_Installation) to simulate having everything under `/nix/store`. I have not tried these instructions.
- If you can't get /nix/store, can you at least get a path that is almost that short? (Ideally you shouldn't have to, but this could help diagnose the problem.)
