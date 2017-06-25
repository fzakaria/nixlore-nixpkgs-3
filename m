From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened VirtualBox is broken
Date: Sun, 25 Jun 2017 06:56:42 +0000
Message-ID: <24512.c310886352@nixpkgs.nixlore.dev>
In-Reply-To: <24512@nixpkgs.nixlore.dev>
References: <24512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24512#issuecomment-310886352
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this. The workaround, in case it's not obvious to somebody, is virtualisation.virtualbox.host.enableHardening = false. And for the benefit of people coming here from a web search, this can manifest as "Failed to open a session for the virtual machine ____" with details like:

The virtual machine 'Steam' has terminated unexpectedly during startup with exit code 1 (0x1).


Result Code: 
NS_ERROR_FAILURE (0x80004005)
Component: 
MachineWrap
Interface: 
IMachine {b2547866-a0a1-4391-8b86-6952d82efaa0}


Or at least, I'm reasonably sure the error I'm experiencing is caused by this issue; it occurs when clicking to open a GTK file box to choose a boot disk while setting up a never-booted VM.
