From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to boot with kernel setting INTEL_IOMMU_DEFAULT_ON
Date: Wed, 12 Nov 2014 20:53:28 +0000
Message-ID: <4956.c62791349@nixpkgs.nixlore.dev>
In-Reply-To: <4956@nixpkgs.nixlore.dev>
References: <4956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4956#issuecomment-62791349
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in theory the kernel is supposed to correctly enable the iommu only
if it is present. If you don't set this flag, you have to manually specify
that you want the iommu enabled at the kernel command line. I have no
problem disabling this if it is actually breaking boot, I was hoping that
it would do the correct thing at boot time like it proposes. It worked fine
for all my hardware, so it wasn't clear if it had known issues. Feel free
to disable it.
On Nov 12, 2014 2:59 AM, "robberer" notifications@github.com wrote:

> Since this kernel setting, introduced with commit d88c5ee
> https://github.com/NixOS/nixpkgs/commit/d88c5eed1d7cb2a6fcd0b10881133b7a79e00a37
> I'm unable to boot my system. I get errors like dmar: DRHD: handling
> fault status reg 3 . I'm using a Intel 520 Series SSD.
> 
> It took me a while to target the problem down to this commit. Got some
> help from @7c6f434c https://github.com/7c6f434c .
> 
> As a workaround I can use intel_iommu=off .
> 
> @wkennington https://github.com/wkennington Why do we need this enabled
> per default ? If I understand this setting correct it's a feature for VM's
> . But to use this feature I must be able to boot my real machine first :-)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4956.
