From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack do not use requireFile (to prevent PUEL violations) anymore
Date: Mon, 24 Jun 2013 13:24:28 +0000
Message-ID: <672.c19906324@nixpkgs.nixlore.dev>
In-Reply-To: <672@nixpkgs.nixlore.dev>
References: <672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/672#issuecomment-19906324
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: No problem, as I also asked myself the same question when installing it the first time and had an answer, it seemed natural to relay you this answer. 

I am too not a lawyer but have to take care of such weird licence-related issues as I am using it in a company... 

Anyway, such reads can be quite funny when finding such clauses (from the PUEL): 

```
The Product is not designed, licensed or intended for use in the design, construction, operation or maintenance of any nuclear facility and Oracle and its licensors disclaim any express or implied warranty of fitness for such uses. 
```

More seriously, the PUEL (available at https://www.virtualbox.org/wiki/VirtualBox_PUEL ) stipulates that: 

```
This license applies if you download the full VirtualBox binaries from the Downloads page. 
```

Which seems to be meaning that the only way to be compliant to the license is not only to accept its license but that any end-user downloads the binaries from the official "Downloads page". 

Also, on a different side of the problem, the licensing FAQ (available at https://www.virtualbox.org/wiki/Licensing_FAQ) contains this Q/A: 

```
> Can I redistribute the VirtualBox extension pack?  
No. The Personal Use and Evaluation License allows you to download the VirtualBox extension pack binaries for personal and academic use and for evaluation, but it does not give you the right to redistribute these binaries.
So you may not put them onto your own websites or other mirrors. We do this because we would presently like to keep track of how many people are downloading these binaries.  
```

Which means that the derivation containing the extension pack can not be distributed through a nix channel because of containing binaries licensed under the PUEL. 

From what I have understood of the problem, the only solution to use in order to be compliant is to force the end-user to download it from the "Downloads page" of virtualbox.org. As the license does not clearly stipulates if the thing can be done manually or automatically, I see here two possible solutions: 
- The ambiguous but automatic one: Find a way to fetch the download page ( https://www.virtualbox.org/wiki/Downloads ), extract the related URL and download the binaries on each end-user system. 
- The approved one: Use requireFile if it really prompts at the end-user installation step and prevents the binaries to be present on a nix channel (I am not sure about these).

Following my habits of "searching how issue X has been handled in Arch ™ ", it seems that their point of view is to let its users download it by themselves: https://wiki.archlinux.org/index.php/VirtualBox_Extras#Extension_pack 
Their last alternative (the AUR one available at https://aur.archlinux.org/packages/virtualbox-ext-oracle/ ) seems to require a PUEL file to be present but is not officially approved by Arch's maintainers. 

I must say that such licensing restrictions are IMO a loss of time for its end users, but we unfortunately do not have the choice to comply with.
