From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: fix asm symlinks
Date: Sun, 04 Mar 2018 19:56:15 +0000
Message-ID: <36303.c370258509@nixpkgs.nixlore.dev>
In-Reply-To: <36303@nixpkgs.nixlore.dev>
References: <36303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36303#issuecomment-370258509
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, git shows:
````
commit 539239d66d55ed7326f5af109d4788a81697b191
Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
Date:   Wed Feb 18 14:53:14 2009 +0000

    * KVM 84.  CIFS/Samba performance still broken.
    * Kernel headers: KVM expects a include/linux/asm-x86 symlink, so
      provide it.
    
    svn path=/nixpkgs/trunk/; revision=14113
````

`include/linux/asm-86` got removed in 2.6.28 almost ten years ago. I doubt anything needs it anymore :)
