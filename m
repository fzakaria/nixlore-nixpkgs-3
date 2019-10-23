From: "smrtak" <smrtak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building open-vm-tools fails with error: Deprecated pre-processor symbol [-Werror]
Date: Wed, 23 Oct 2019 12:22:10 +0000
Message-ID: <71311.c545417349@nixpkgs.nixlore.dev>
In-Reply-To: <71311@nixpkgs.nixlore.dev>
References: <71311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71311#issuecomment-545417349
X-GitHub-Login: smrtak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ilyaGotfryd It would be best if the package could be updated so everyone can have it fixed, and I believe it isn't extremely straightforward because there's a downstream patch that needs syncing.
> 
> You could try the following, which is just applying the aforementioned patch in an overlay.
> 
> ```
> open-vm-tools = super.open-vm-tools.overrideAttrs (oldAttrs: {
>   patches = oldAttrs.patches ++ [ 
>     # Remove GLib 2.32 Deprecations 
>     (self.fetchpatch {
>       url = "https://github.com/vmware/open-vm-tools/commit/a7c141fc5278146b86c71502f60767962b752af7.patch";
>       sha256 = self.stdenv.lib.fakeSha256;
>     })
>   ];
> });
> ```

Thank you all for help on this topic.
I am bit struggling to implement your fix. 
https://pastebin.com/0D3cSn7g
For some reason it's skipping patch application.
Do you have any advice? Please.
I am new to NixOS
