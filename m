From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to boot with kernel setting INTEL_IOMMU_DEFAULT_ON
Date: Fri, 14 Nov 2014 18:32:22 +0000
Message-ID: <4956.c63108323@nixpkgs.nixlore.dev>
In-Reply-To: <4956@nixpkgs.nixlore.dev>
References: <4956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4956#issuecomment-63108323
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is definitely a problem as the default kernel options need to work for most users. Since this option wasn't deemed generic enough for the kernel devs to enable by default, we can leave this off. This is disabled by default now as of 557a3c92e3cb5f81e9d1a72ab9cfc1964a3dadd6.

As for enabling DMAR, I'm currently using it on a couple boxes for device passthrough to some workstation virtual machines. I was hoping that I wouldn't have to keep the intel_iommu=on flag in my kernel command line by enabling this. I was under the impression at the time that it wouldn't breakdown at boot and that it would just cleanly fail if the iommu wasn't available. I wonder if your iommu implementation is just broken? Either way, if its a problem it should definitely remain off.
